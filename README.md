# 🛠️ Windows System Repair Script

A simple but powerful batch script to repair common Windows system issues, including file corruption, cache problems, and system image errors.

## 🔧 Features
- Deletes corrupted `IconCache.db` to fix missing or wrong icons
- Runs `sfc /scannow` to scan and repair system files
- Uses `DISM` tools to check and repair the Windows image:
  - `/CheckHealth`
  - `/ScanHealth`
  - `/RestoreHealth`
- Option to run **fully automatic** or **step-by-step with confirmation**
- Safe and user-friendly interface
- Requires administrator rights (clear warning included)

## ⚠️ Warning
This script restarts your computer at the end.  
Make sure to **save all your work** before running it.

## ▶️ How to Use

### 1. Download
Click on `repair_system.bat` and save it to your PC.

### 2. Run as Administrator
- Right-click the `.bat` file
- Select **"Run as administrator"**

> 💡 If you don't see the option, you may need to show file extensions first in File Explorer.

### 3. Choose Mode
You’ll be asked:
> "Do you want to run ALL commands automatically without confirming each step?"

- Press **Y** for fully automatic mode
- Press **N** to confirm each step manually

### 4. Wait
The script will run each repair tool in order. This may take 10–20 minutes depending on your system.

### 5. Restart
Your PC will automatically restart after completion.

---

## 📂 File Structure