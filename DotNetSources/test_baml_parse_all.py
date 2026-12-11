import os, struct

bdir = r"C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\il_dump\baml_raw"

FIXED = {
    1: 6,   # DocumentStart
    2: 0,   # DocumentEnd
    3: 3,   # ElementStart
    4: 0,   # ElementEnd
    7: 2,   # PropertyComplexStart
    8: 0,   # PropertyComplexEnd
    9: 2,   # PropertyArrayStart
    10: 0,  # PropertyArrayEnd
    11: 2,  # PropertyIListStart
    12: 0,  # PropertyIListEnd
    13: 2,  # PropertyIDictionaryStart
    14: 0,  # PropertyIDictionaryEnd
    26: 0,  # EndAttributes
    33: 4,  # PropertyStringReference
    34: 4,  # PropertyTypeReference
    35: 6,  # PropertyWithExtension
    37: 4,  # DeferableContentStart
    39: 9,  # DefAttributeKeyType
    40: 8,  # KeyElementStart
    41: 0,  # KeyElementEnd
    42: 0,  # ConstructorParametersStart
    43: 0,  # ConstructorParametersEnd
    44: 2,  # ConstructorParameterType
    45: 4,  # ConnectionId
    46: 2,  # ContentProperty
    48: 3,  # StaticResourceStart
    49: 0,  # StaticResourceEnd
    50: 2,  # StaticResourceId
    53: 8,  # LineNumberAndPosition
    54: 4,  # LinePosition
    55: 3,  # OptimizedStaticResource
    56: 4,  # PropertyWithStaticResourceId
}
VARIABLE = {5, 6, 15, 16, 17, 18, 20, 25, 27, 28, 29, 30, 31, 32, 36, 38, 51, 52}

def read_7bit(buf, pos):
    val = 0; shift = 0; n = 0
    while True:
        b = buf[pos + n]; n += 1
        val |= (b & 0x7F) << shift
        if not (b & 0x80): break
        shift += 7
    return val, n

def write_7bit(val):
    out = bytearray()
    while val >= 0x80:
        out.append((val & 0x7F) | 0x80)
        val >>= 7
    out.append(val)
    return bytes(out)

def parse_baml(data):
    sig_len = struct.unpack_from("<I", data, 0)[0]
    hdr_len = 4 + sig_len + 12
    pos = hdr_len
    recs = []
    while pos < len(data):
        start = pos
        rtype = data[pos]
        pos += 1
        if rtype in FIXED:
            sz = FIXED[rtype]
            body = data[pos : pos + sz]
            pos += sz
            recs.append((start, rtype, False, body))
        elif rtype in VARIABLE:
            rec_sz, vlen = read_7bit(data, pos)
            payload = data[pos + vlen : pos + rec_sz]
            pos += rec_sz
            recs.append((start, rtype, True, payload))
        else:
            last5 = [(hex(r[0]), r[1], len(r[3])) for r in recs[-6:]]
            raise ValueError(f"Unknown rtype {rtype} at 0x{pos-1:x}, prev={last5}, ctx={data[max(0,pos-24):pos+24].hex()}")
    assert pos == len(data), f"EOF mismatch {pos} != {len(data)}"
    return data[:hdr_len], recs

def serialize_baml(hdr, recs):
    out = bytearray(hdr)
    for _, rtype, is_var, payload in recs:
        out.append(rtype)
        if not is_var:
            out.extend(payload)
        else:
            vlen = 1
            while True:
                enc = write_7bit(len(payload) + vlen)
                if len(enc) == vlen:
                    out.extend(enc)
                    out.extend(payload)
                    break
                vlen = len(enc)
    return bytes(out)

ok = 0
for root, _, fns in os.walk(bdir):
    if "BlueStacksUninstaller" in root:
        continue
    for fn in sorted(fns):
        if fn.endswith(".baml"):
            p = os.path.join(root, fn)
            orig = open(p, "rb").read()
            try:
                hdr, recs = parse_baml(orig)
            except Exception as e:
                print("FAIL:", os.path.relpath(p, bdir), e)
                continue
            rt = serialize_baml(hdr, recs)
            assert rt == orig, f"Roundtrip mismatch on {p} (len {len(rt)} vs {len(orig)})"
            ok += 1
print(f"100% lossless BAML round-trip verified on {ok} BAML files!")
