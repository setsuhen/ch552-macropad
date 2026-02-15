# Start here — step-by-step guide

This guide explains **what this is** and **exactly what to do**, in order. Do the steps from top to bottom.

---

## What is this?

You have a **small keyboard with 15 keys and 3 knobs** (a “macropad”). Right now it probably uses the factory firmware. We’re going to **replace that with custom firmware** so you get:

- Media keys (volume, play/pause, etc.)
- A one-key macro for League of Legends (shop buy)
- Extra “layers” so the same keys can do different things

**You only do this once.** After you flash the pad, it keeps the new firmware forever. You don’t run any program when your computer starts.

---

## What you need

- Your **macropad** (the 15-key, 3-knob device)
- A **USB cable** to connect it to your PC
- This **folder** on your computer:  
  `c:\Users\aholl\OneDrive\Desktop\cursor projects\ch552-macropad`
- A **GitHub account** (free at github.com if you don’t have one)

---

## Big picture (2 parts)

1. **Part A:** Get a file called **firmware.ihx**. That file is the new “brain” for your macropad. We get it from GitHub (the computer in the cloud builds it for you).
2. **Part B:** **Flash** that file onto your macropad (copy it into the pad’s memory). We do that with a script on your PC.

Below is each part in small steps.

---

# Part A — Get the firmware file

The firmware has to be **built** (turned from code into a file). That’s already set up to happen on **GitHub** when you push this folder. You don’t install any build tools.

---

### Step A1 — Create a new repo on GitHub

1. Go to **https://github.com** and sign in.
2. Click the **+** (top right) → **New repository**.
3. **Repository name:** type `ch552-macropad` (or any name you like).
4. Leave everything else as default. **Do not** check “Add a README”.
5. Click **Create repository**.

You’ll see a page that says “Quick setup” and maybe a URL like  
`https://github.com/YOUR_USERNAME/ch552-macropad.git`.  
Leave this page open; you’ll need **YOUR_USERNAME** in a moment.

---

### Step A2 — Push this folder to GitHub

We’re going to send the contents of your `ch552-macropad` folder to that new repo. Then GitHub will build the firmware for you.

1. On your PC, press **Windows key**, type **PowerShell**, and open **Windows PowerShell**.
2. Copy and paste this **exact** line and press Enter (this goes to your project folder):

   ```powershell
   cd "c:\Users\aholl\OneDrive\Desktop\cursor projects\ch552-macropad"
   ```

3. Then run these lines **one by one** (replace `YOUR_USERNAME` with your real GitHub username, e.g. `jane` if your profile is github.com/jane):

   ```powershell
   git init
   ```
   Press Enter. Then:

   ```powershell
   git add .
   ```
   Press Enter. Then:

   ```powershell
   git commit -m "Add macropad firmware"
   ```
   Press Enter. Then (use **your** username and repo name):

   ```powershell
   git remote add origin https://github.com/YOUR_USERNAME/ch552-macropad.git
   ```
   Press Enter. Then:

   ```powershell
   git branch -M main
   ```
   Press Enter. Then:

   ```powershell
   git push -u origin main
   ```
   Press Enter. If it asks for your GitHub username and password, use your username and a **Personal Access Token** (not your normal password — GitHub has a “Tokens” section in Settings if you need to create one).

When it finishes, your folder is on GitHub.

---

### Step A3 — Let GitHub build the firmware

1. In your browser, go to **your repo**:  
   `https://github.com/YOUR_USERNAME/ch552-macropad`
2. Click the **Actions** tab at the top.
3. On the left, you should see a workflow named **Build firmware**. Click it.
4. You’ll see a run that started (often “Build firmware” or “build”). Click that run.
5. Wait until the list of steps has a **green checkmark** next to it (might take 1–3 minutes). If something is red, see “If something goes wrong” at the end.
6. When it’s green, scroll to the bottom. Under **Artifacts** you’ll see **firmware**. Click **firmware** to download it. It will download a zip file.

---

### Step A4 — Put the firmware file in your project folder

1. Open your **Downloads** folder (or wherever the file went).
2. Find the zip file you just downloaded (something like `firmware.zip` or the name of the artifact).
3. **Right‑click** it → **Extract All** (or double‑click and drag the contents out). You should get a file named **firmware.ihx**.
4. **Copy** that **firmware.ihx** file.
5. Open this folder on your PC:  
   `c:\Users\aholl\OneDrive\Desktop\cursor projects\ch552-macropad`
6. **Paste** **firmware.ihx** into that folder (same place where **Flash-Macropad.ps1** is).

Part A is done. You now have the firmware file on your PC in the right place.

---

# Part B — Flash the firmware onto your macropad

“Flashing” means copying the **firmware.ihx** file into the macropad’s memory. The pad has to be in **bootloader mode** so it will accept the new firmware. You only have a few seconds each time you put it in bootloader, so we’ll get the script ready first, then put the pad in bootloader and flash right away.

---

### Step B1 — Get ready to flash

1. Open the folder:  
   `c:\Users\aholl\OneDrive\Desktop\cursor projects\ch552-macropad`
2. Check that **firmware.ihx** is in this folder (from Part A).
3. Find **Flash-Macropad.ps1**. Leave this folder open; you’ll double‑click that file in Step B3.

---

### Step B2 — Put the macropad in bootloader mode

You only do this **right before** you run the script and press Enter. The pad stays in bootloader for a short time.

1. **Unplug** the macropad from USB.
2. **Choose one:**
   - **If your pad has a small button labeled BOOT (or something similar):**  
     Hold that button down. While holding, **plug the USB cable back in**. Then let go of the button.
   - **If your pad has no BOOT button:**  
     You need to **short two pins** (RST and GND) with a wire or paperclip for a second. With that short in place, plug the USB in, then remove the short. (If you’re not sure, try the BOOT button first if you see any small button besides the keys.)
3. The pad is now in **bootloader mode**. Go straight to Step B3.

---

### Step B3 — Run the flash script

1. **Double‑click** **Flash-Macropad.ps1** in the `ch552-macropad` folder.  
   (If Windows asks “Do you want to run this script?”, choose **Run** or **Run anyway**.)
2. A blue window (PowerShell) will open and show some instructions.
3. When it says something like **“Press ENTER after the pad is in bootloader and plugged in”** — press **Enter** on your keyboard **right away** (you already put it in bootloader in B2).
4. The script will send the firmware to the pad. Wait until it says **“Done”** or **“Unplug and plug the pad back in”**.
5. **Unplug** the macropad, then **plug it back in**.

You’re done. The macropad is now using the new firmware. You don’t need to run the script again unless you want to update the firmware later.

---

## If something goes wrong

- **“No .ihx file found”**  
  The script can’t find **firmware.ihx**. Make sure you extracted the zip from GitHub and put **firmware.ihx** in the same folder as **Flash-Macropad.ps1**.

- **“wchisp not found”**  
  Close PowerShell (and the script window), open a **new** PowerShell, and try running the script again. The flashing tool (wchisp) is already installed; a new window picks it up.

- **Flash failed / error**  
  The pad was probably not in bootloader anymore (it only stays that way a few seconds). Do Step B2 again (unplug → bootloader → plug in), then **immediately** run the script again and press Enter as soon as it asks.

- **GitHub build is red / failed**  
  On the Actions page, click the red run and read the error. Often it’s a typo in the repo URL or branch name. You can try “Re-run all jobs” or fix the command where it failed and push again.

---

## Quick checklist

- [ ] Created a new GitHub repo and pushed the `ch552-macropad` folder (Part A1–A2).
- [ ] Waited for the “Build firmware” Action to finish and downloaded the **firmware** artifact (Part A3).
- [ ] Put **firmware.ihx** inside `ch552-macropad` (Part A4).
- [ ] Unplugged the pad, put it in bootloader, plugged it in (Part B2).
- [ ] Ran **Flash-Macropad.ps1** and pressed Enter when asked (Part B3).
- [ ] Unplugged and replugged the pad.

If you do these in order, the pad will be running the new firmware with the least chance of confusion.
