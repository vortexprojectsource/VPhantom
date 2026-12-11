import hashlib, os, pathlib, struct, subprocess, time

SCR = pathlib.Path(r'C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch')
E2FS = pathlib.Path(r'C:\Users\vik\AppData\Local\Temp\opencode\vp_tools\e2fs')
DEBUGFS = str(E2FS / 'debugfs.exe')
E2FSCK = str(E2FS / 'e2fsck.exe')
RAW = SCR / 'vp_work_ext4.raw'
VHD_LIVE = pathlib.Path(r'C:\Users\vik\AppData\Local\Programs\VPhantom\Data\Engine\Pie64\Root.vhd')

def to_cyg(p: pathlib.Path) -> str:
    s = str(p.resolve()).replace('\\', '/')
    return f'/cygdrive/{s[0].lower()}{s[2:]}'

def update_vhd_checksum(ftr: bytearray) -> bytes:
    ftr[64:68] = b'\x00\x00\x00\x00'
    s = sum(ftr)
    struct.pack_into('>I', ftr, 64, (~s) & 0xFFFFFFFF)
    return bytes(ftr)

def sync_raw_to_vhd(raw_path: pathlib.Path, vhd_path: pathlib.Path):
    with open(vhd_path, 'r+b') as vf, open(raw_path, 'rb') as rf:
        vf.seek(0, 2); sz = vf.tell()
        vf.seek(sz - 512); ftr = bytearray(vf.read(512))
        assert ftr[:8] == b'conectix' and struct.unpack_from('>I', ftr, 60)[0] == 3
        dyn_off = struct.unpack_from('>Q', ftr, 16)[0]
        vf.seek(dyn_off); dh = vf.read(1024); assert dh[:8] == b'cxsparse'
        bat_off = struct.unpack_from('>Q', dh, 16)[0]
        max_bat, bs = struct.unpack_from('>II', dh, 28)
        vf.seek(bat_off)
        bat = list(struct.unpack(f'>{max_bat}I', vf.read(max_bat * 4)))
        bmp_size = (((bs // 512 + 7) // 8 + 511) // 512) * 512
        # Read MBR from blk 0 to get partition offset
        assert bat[0] != 0xFFFFFFFF
        vf.seek(bat[0] * 512 + bmp_size)
        blk0 = bytearray(vf.read(bs))
        pt, lba, secs = struct.unpack('<B3xII', blk0[450:462])
        part_off = lba * 512
        part_sz = secs * 512
        assert part_off + part_sz <= max_bat * bs

        # Track end of data (right before trailing footer at sz - 512)
        eof_pos = sz - 512
        # Must stay 512-byte aligned
        assert eof_pos % 512 == 0
        updated_blks = 0
        alloc_blks = 0

        cur_blk = part_off // bs
        end_blk = (part_off + part_sz + bs - 1) // bs
        for b in range(cur_blk, end_blk):
            v_start = b * bs
            v_end = v_start + bs
            # Compose target 2MB block bytes
            ov_start = max(v_start, part_off)
            ov_end = min(v_end, part_off + part_sz)
            rf.seek(ov_start - part_off)
            part_chunk = rf.read(ov_end - ov_start)
            if ov_start == v_start and len(part_chunk) == bs:
                new_blk = part_chunk
            else:
                # Boundary block (blk 0 contains MBR before 1MB + first 1MB of ext4!)
                if bat[b] != 0xFFFFFFFF:
                    vf.seek(bat[b] * 512 + bmp_size)
                    cur_buf = bytearray(vf.read(bs))
                else:
                    cur_buf = bytearray(bs)
                cur_buf[ov_start - v_start : ov_end - v_start] = part_chunk
                new_blk = bytes(cur_buf)

            if bat[b] == 0xFFFFFFFF:
                if not any(new_blk):
                    continue
                # Allocate new block at eof_pos
                sec_idx = eof_pos // 512
                vf.seek(eof_pos)
                vf.write(b'\xff' * bmp_size)
                vf.write(new_blk)
                eof_pos += bmp_size + bs
                bat[b] = sec_idx
                alloc_blks += 1
                updated_blks += 1
            else:
                vf.seek(bat[b] * 512 + bmp_size)
                old_blk = vf.read(bs)
                if old_blk != new_blk:
                    # Ensure bitmap is all 1s
                    vf.seek(bat[b] * 512)
                    vf.write(b'\xff' * bmp_size)
                    vf.seek(bat[b] * 512 + bmp_size)
                    vf.write(new_blk)
                    updated_blks += 1

        if alloc_blks > 0:
            vf.seek(bat_off)
            vf.write(struct.pack(f'>{max_bat}I', *bat))
            vf.seek(eof_pos)
            vf.write(update_vhd_checksum(ftr))
            vf.truncate(eof_pos + 512)
        print(f'Synced RAW -> {vhd_path.name}: updated_blks={updated_blks} alloc_blks={alloc_blks}')

# First inspect vendor/etc/init.sh & manifest + find adbd trigger
cmd0 = SCR / 'dbg_inspect_vendor.txt'
cmd0.write_text(
    'cat /android/system/vendor/etc/init.sh\n'
    'cat /android/system/etc/init/adbd.rc\n'
    'ls -l /android/system/vendor/etc/vintf\n'
    'cat /android/system/vendor/etc/vintf/manifest.xml\n',
    encoding='ascii'
)
r0 = subprocess.run([DEBUGFS, '-f', str(cmd0), str(RAW)], capture_output=True, text=True)
print(r0.stdout[:7000])

# Restore ONLY servicemanager.rc, wifi-events.rc, SYS_RC_DISABLE, VENDOR_RC_DISABLE
# while KEEPING ramdisk.img (extract/64K/no-bootchart/no-pagefusion), build.prop, atrace.rc (0), vphantom_init.sh!
SYS_RC = ['cameraserver.rc', 'drmserver.rc', 'mediadrmserver.rc', 'thermalservice.rc', 'storaged.rc', 'wificond.rc', 'mdnsd.rc']
VEN_RC = [
    'android.hardware.camera.provider@2.4-service.rc',
    'android.hardware.cas@1.0-service.rc',
    'android.hardware.dumpstate@1.0-service.rc',
    'android.hardware.light@2.0-service.rc',
    'android.hardware.gnss@1.0-service.rc',
    'android.hardware.drm@1.0-service.rc',
    'android.hardware.drm@1.1-service.clearkey.rc',
    'android.hardware.drm@1.1-service.widevine.rc',
]
wr = [
    'cd /android/system/etc/init',
    'rm servicemanager.rc', f'write {to_cyg(SCR / "orig_servicemanager.rc")} servicemanager.rc',
    'sif servicemanager.rc mode 0100664', 'sif servicemanager.rc uid 1000', 'sif servicemanager.rc gid 1000',
    'rm wifi-events.rc', f'write {to_cyg(SCR / "orig_wifi-events.rc")} wifi-events.rc',
    'sif wifi-events.rc mode 0100664', 'sif wifi-events.rc uid 1000', 'sif wifi-events.rc gid 1000',
]
for fn in SYS_RC:
    wr += [f'rm {fn}', f'write {to_cyg(SCR / ("orig_s_" + fn))} {fn}', f'sif {fn} mode 0100664', f'sif {fn} uid 1000', f'sif {fn} gid 1000']
wr.append('cd /android/system/vendor/etc/init')
for fn in VEN_RC:
    wr += [f'rm {fn}', f'write {to_cyg(SCR / ("orig_v_" + fn))} {fn}', f'sif {fn} mode 0100664', f'sif {fn} uid 1000', f'sif {fn} gid 1000']

wcmd = SCR / 'dbg_restore_rc.txt'
wcmd.write_text('\n'.join(wr) + '\n', encoding='ascii')
rw = subprocess.run([DEBUGFS, '-w', '-f', str(wcmd), str(RAW)], capture_output=True, text=True)
print('debugfs restore rc=', rw.returncode)
assert rw.returncode == 0, rw.stderr
rc_fs = subprocess.run([E2FSCK, '-fn', str(RAW)], capture_output=True, text=True)
print('e2fsck post rc=', rc_fs.returncode, rc_fs.stdout.strip())
assert rc_fs.returncode == 0

sync_raw_to_vhd(RAW, VHD_LIVE)
sevenz = r'C:\Users\vik\AppData\Local\Programs\VPhantom\BSX\7z.exe'
r7 = subprocess.run([sevenz, 't', str(VHD_LIVE)], capture_output=True, text=True)
print('7z t Root.vhd rc=', r7.returncode)
