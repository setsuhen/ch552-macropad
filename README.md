# Macropad firmware — minimal steps

Flash once; the pad keeps the firmware. Nothing to run when your PC starts.

---

## What you do (only 3 things)

### 1. Get the firmware file (one time)

- Push this folder to GitHub (see [Push to GitHub](#push-to-github) below if you need steps).
- On GitHub, open **Actions** → run **Build firmware** (or it runs automatically on push).
- When it’s green, open the run → **Artifacts** → download **firmware**.
- Unzip and put **firmware.ihx** inside this folder:  
  `ch552-macropad`

### 2. Put the pad in bootloader

- Unplug the macropad.
- **If it has a BOOT button:** Hold BOOT, plug USB in, then release.
- **If it has no BOOT button:** Short **RST** to **GND** (e.g. with a wire), plug USB in, then remove the short.

### 3. Run the flash script

- Double‑click **Flash-Macropad.ps1** (or in PowerShell: `.\Flash-Macropad.ps1`).
- When it says “Press ENTER after the pad is in bootloader”, press Enter.
- Unplug and plug the pad back in. Done.

---

## Push to GitHub (one time, if you haven’t)

1. Create a new repo on github.com (e.g. `ch552-macropad`), leave it empty (no README).
2. In PowerShell, in this folder:
   ```powershell
   cd "c:\Users\aholl\OneDrive\Desktop\cursor projects\ch552-macropad"
   git init
   git add .
   git commit -m "Add macropad firmware and build"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/ch552-macropad.git
   git push -u origin main
   ```
   (Replace `YOUR_USERNAME` with your GitHub username.)

After that, the **Build firmware** action will run and you can download the artifact as in step 1 above.

---

## If something goes wrong

- **“No .ihx file found”** → Download the **firmware** artifact from Actions and put **firmware.ihx** in the `ch552-macropad` folder.
- **“wchisp not found”** → Close and reopen PowerShell (wchisp is already installed and on your PATH).
- **Flash failed** → The pad only stays in bootloader a few seconds. Unplug, put it in bootloader again, plug in, then run the script and press Enter right away.

More detail (bootloader, pinout, keymap) is in **README-full.md** if you need it.
