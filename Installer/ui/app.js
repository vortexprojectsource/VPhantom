const post = (payload) => window.chrome.webview.postMessage(JSON.stringify(payload));

const appShell = document.querySelector(".app-shell");
const splashStage = document.getElementById("splashStage");
const installerStage = document.getElementById("installerStage");
const vidMasuk = document.getElementById("vidMasuk");
const vidKeluar = document.getElementById("vidKeluar");
const splashStatus = document.querySelector(".splash-status");
const extractFill = document.getElementById("extractFill");
const extractLabel = document.getElementById("extractLabel");

const viewSetup = document.getElementById("viewSetup");
const viewProgress = document.getElementById("viewProgress");
const viewDone = document.getElementById("viewDone");
const viewError = document.getElementById("viewError");
const viewUninstall = document.getElementById("viewUninstall");

const runtimeList = document.getElementById("runtimeList");
const installPathText = document.getElementById("installPathText");
const freeSpaceLabel = document.getElementById("freeSpaceLabel");
const toggleShortcut = document.getElementById("toggleShortcut");
const progressTitle = document.getElementById("progressTitle");
const installFill = document.getElementById("installFill");
const installPct = document.getElementById("installPct");
const installLabel = document.getElementById("installLabel");
const doneTitle = document.getElementById("doneTitle");
const donePathText = document.getElementById("donePathText");
const btnLaunch = document.getElementById("btnLaunch");
const errorText = document.getElementById("errorText");
const uninstallPathText = document.getElementById("uninstallPathText");

let introEnded = false;
let extractDone = false;
let outroStarted = false;
let verifyMode = false;
let verifyInstallPath = "";
let selectedImage = "Pie64";
let installPath = "";
let createShortcut = true;
let uninstallPath = "";

// Window drag & chrome controls
document.getElementById("dragZone").addEventListener("mousedown", (e) => {
  if (e.button === 0 && !e.target.closest("button")) {
    post({ action: "drag" });
  }
});
document.getElementById("btnMin").addEventListener("click", () => post({ action: "minimize" }));
document.getElementById("btnClose").addEventListener("click", () => post({ action: "close" }));
document.getElementById("btnDoneClose").addEventListener("click", () => post({ action: "close" }));
document.getElementById("btnErrorClose").addEventListener("click", () => post({ action: "close" }));
document.getElementById("btnCancelUninstall").addEventListener("click", () => post({ action: "close" }));
document.getElementById("btnRetry").addEventListener("click", () => showView(viewSetup));
document.getElementById("btnConfirmUninstall").addEventListener("click", () => {
  progressTitle.textContent = "Uninstalling VPhantom";
  installFill.style.width = "6%";
  installPct.textContent = "6%";
  installLabel.textContent = "Preparing uninstall...";
  showView(viewProgress);
  post({ action: "uninstall", path: uninstallPath });
});

// Intro -> freeze on last frame -> Outro orchestration
function tryStartOutro() {
  if (outroStarted || !introEnded || !extractDone) return;
  outroStarted = true;
  splashStatus.classList.add("is-hidden");

  // Paint first frame of keluar before hiding masuk so transition has zero blank gap
  vidKeluar.currentTime = 0;
  const swap = () => {
    vidKeluar.classList.add("is-visible");
    requestAnimationFrame(() => vidMasuk.classList.remove("is-visible"));
  };
  vidKeluar.addEventListener("playing", swap, { once: true });
  vidKeluar.play().catch(() => enterMainUI());
}

function enterMainUI() {
  splashStage.classList.remove("is-active");
  appShell.classList.add("show-wallpaper", "show-chrome");
  setTimeout(() => {
    installerStage.classList.add("is-active");
    if (verifyMode) {
      setTimeout(() => {
        post({ action: "capture", name: "04_main_ui.png", exitAfter: !verifyInstallPath });
        if (verifyInstallPath) {
          setTimeout(() => {
            showView(viewProgress);
            post({ action: "install", path: verifyInstallPath, image: selectedImage, shortcut: false });
            setTimeout(() => post({ action: "capture", name: "05_progress.png", exitAfter: false }), 1200);
          }, 300);
        }
      }, 750);
    }
  }, 140);
}

vidMasuk.addEventListener("ended", () => {
  // Freeze naturally on final frame while extraction completes
  vidMasuk.pause();
  introEnded = true;
  if (verifyMode) {
    post({ action: "capture", name: "02_frozen.png", exitAfter: false });
    setTimeout(() => tryStartOutro(), 250);
  } else {
    tryStartOutro();
  }
});

vidKeluar.addEventListener("playing", () => {
  if (verifyMode) {
    setTimeout(() => post({ action: "capture", name: "03_outro.png", exitAfter: false }), 900);
  }
}, { once: true });

vidKeluar.addEventListener("ended", () => {
  enterMainUI();
});

// Fallback if video fails to decode
vidMasuk.addEventListener("error", () => {
  introEnded = true;
  if (extractDone) enterMainUI();
});

// Setup UI interactions
function renderImages(images) {
  runtimeList.innerHTML = "";
  if (!images || !images.length) return;
  selectedImage = images[0].id;

  images.forEach((img) => {
    const btn = document.createElement("button");
    btn.type = "button";
    btn.className = "runtime-pill" + (img.id === selectedImage ? " is-selected" : "");
    btn.innerHTML = `<span>${img.label}</span><span class="runtime-size">${img.size}</span>`;
    btn.addEventListener("click", () => {
      selectedImage = img.id;
      runtimeList.querySelectorAll(".runtime-pill").forEach((el) => el.classList.remove("is-selected"));
      btn.classList.add("is-selected");
    });
    runtimeList.appendChild(btn);
  });
}

function showView(target) {
  [viewSetup, viewProgress, viewDone, viewError, viewUninstall].forEach((v) => v.classList.remove("is-active"));
  target.classList.add("is-active");
}

document.getElementById("btnBrowse").addEventListener("click", () => {
  post({ action: "browse", path: installPath });
});

toggleShortcut.addEventListener("click", () => {
  createShortcut = !createShortcut;
  toggleShortcut.classList.toggle("is-on", createShortcut);
  toggleShortcut.setAttribute("aria-checked", String(createShortcut));
});

document.getElementById("btnInstall").addEventListener("click", () => {
  progressTitle.textContent = "Installing VPhantom";
  installFill.style.width = "2%";
  installPct.textContent = "2%";
  installLabel.textContent = "Preparing environment...";
  showView(viewProgress);
  post({
    action: "install",
    path: installPath,
    image: selectedImage,
    shortcut: createShortcut
  });
});

document.getElementById("btnLaunch").addEventListener("click", () => {
  post({ action: "launch", image: selectedImage });
});

// Receive backend events
window.chrome.webview.addEventListener("message", (ev) => {
  const msg = typeof ev.data === "string" ? JSON.parse(ev.data) : ev.data;
  switch (msg.event) {
    case "enable_verify":
      verifyMode = true;
      verifyInstallPath = msg.installPath || "";
      setTimeout(() => post({ action: "capture", name: "01_intro.png", exitAfter: false }), 1200);
      break;
    case "extract_progress":
      extractFill.style.width = `${Math.max(8, msg.percent)}%`;
      if (msg.label) extractLabel.textContent = msg.label;
      break;
    case "extract_done":
      extractFill.style.width = "100%";
      extractDone = true;
      installPath = msg.defaultPath || "";
      installPathText.textContent = installPath;
      freeSpaceLabel.textContent = msg.freeSpace ? `${msg.freeSpace} free` : "";
      renderImages(msg.images);
      tryStartOutro();
      break;
    case "folder_selected":
      installPath = msg.path;
      installPathText.textContent = installPath;
      freeSpaceLabel.textContent = msg.freeSpace ? `${msg.freeSpace} free` : "";
      break;
    case "enable_uninstall_verify":
      verifyMode = true;
      setTimeout(() => post({ action: "capture", name: "07_uninstall.png", exitAfter: true }), 500);
      break;
    case "enter_uninstall":
      vidMasuk.pause();
      vidKeluar.pause();
      uninstallPath = msg.path || "";
      uninstallPathText.textContent = uninstallPath || "VPhantom Installation";
      showView(viewUninstall);
      splashStage.classList.remove("is-active");
      appShell.classList.add("show-wallpaper", "show-chrome");
      installerStage.classList.add("is-active");
      break;
    case "install_progress":
      installFill.style.width = `${msg.percent}%`;
      installPct.textContent = `${msg.percent}%`;
      if (msg.label) installLabel.textContent = msg.label;
      break;
    case "install_error":
      errorText.textContent = msg.message || "Setup encountered an error.";
      showView(viewError);
      break;
    case "install_done":
      doneTitle.textContent = "VPhantom is ready";
      btnLaunch.style.display = "";
      donePathText.textContent = `Installed at ${msg.path}`;
      showView(viewDone);
      if (verifyMode && verifyInstallPath) {
        setTimeout(() => post({ action: "capture", name: "06_done.png", exitAfter: true }), 650);
      }
      break;
    case "uninstall_done":
      doneTitle.textContent = "VPhantom removed";
      btnLaunch.style.display = "none";
      donePathText.textContent = "All VPhantom files, driver services, and registry entries were removed.";
      showView(viewDone);
      break;
  }
});

// Start intro video and tell C++ backend to begin staging extraction
vidMasuk.play().catch(() => { introEnded = true; });
post({ action: "ready" });
