# 🚀 Complete Windows 11 Developer Setup Guide

> This guide will get you from zero to coding in ~30-45 minutes

**Status:** Follow these steps IN ORDER. Do not skip any steps.

---

## Step 1: Install Visual Studio Code (5 minutes)

### What it is:
A code editor - where you write your code

### Installation:
1. Go to: https://code.visualstudio.com/Download
2. Click **"Windows Stable"** (blue button)
3. Run the installer file that downloads
4. Click "Next" through all prompts
5. **IMPORTANT:** Check the box for "Add to PATH" before installing
6. Click "Install"
7. Wait for it to finish

### Verify it works:
- Open Start Menu
- Type "code"
- Click "Visual Studio Code"
- You should see a welcome screen

✅ **DONE - Move to Step 2**

---

## Step 2: Install Git (5 minutes)

### What it is:
Git lets you download code from GitHub and save changes

### Installation:
1. Go to: https://git-scm.com/download/win
2. Click the **blue download button** (64-bit recommended)
3. Run the installer
4. Click "Next" for all prompts (defaults are fine)
5. When you see "Choose the default editor used by Git" → Select "Visual Studio Code"
6. Continue clicking "Next"
7. Click "Install"

### Verify it works:
1. Press **Windows Key + R**
2. Type: `cmd`
3. Press Enter (Command Prompt opens)
4. Type: `git --version`
5. Press Enter
6. You should see: `git version X.XX.X` (any version is fine)

✅ **DONE - Move to Step 3**

---

## Step 3: Install Node.js (5 minutes)

### What it is:
Node.js runs JavaScript/TypeScript code and manages packages

### Installation:
1. Go to: https://nodejs.org/
2. Click **"LTS"** button (on the left)
3. Run the installer
4. Click "Next" through all prompts
5. **IMPORTANT:** Check "Automatically install necessary tools" at the end
6. Click "Install"

### Verify it works:
1. Open Command Prompt (Windows Key + R → type `cmd`)
2. Type: `node --version`
3. Press Enter
4. You should see: `v18.X.X` or higher
5. Type: `npm --version`
6. Press Enter
7. You should see: `9.X.X` or higher

✅ **DONE - Move to Step 4**

---

## Step 4: Install Bun (3 minutes)

### What it is:
Bun is a JavaScript runtime (faster than Node.js) - used by your opencode project

### Installation:
1. Open Command Prompt (Windows Key + R → type `cmd`)
2. Copy and paste this command:
```
curl -fsSL https://bun.sh/install.ps1 | powershell
```
3. Press Enter
4. Wait for it to complete
5. Close Command Prompt
6. Open a **NEW** Command Prompt (important!)
7. Type: `bun --version`
8. Press Enter
9. You should see: `1.X.X` or similar

✅ **DONE - Move to Step 5**

---

## Step 5: Install GitHub CLI (5 minutes)

### What it is:
GitHub CLI lets you manage your repos from the terminal

### Installation:
1. Go to: https://github.com/cli/cli#installation
2. Under Windows section, click **"msi" installer download**
3. Run the installer
4. Click "Next" through all prompts
5. Click "Install"

### Verify it works:
1. Open Command Prompt
2. Type: `gh --version`
3. Press Enter
4. You should see a version number

✅ **DONE - Move to Step 6**

---

## Step 6: Authenticate with GitHub (5 minutes)

### What it is:
Connecting your computer to your GitHub account

### Setup:
1. Open Command Prompt
2. Type: `gh auth login`
3. Press Enter
4. You'll see questions:
   - "What is your preferred protocol for Git operations?" → Press Enter (HTTPS is fine)
   - "Authenticate Git with your GitHub credentials?" → Type `Y` → Press Enter
   - "How would you like to authenticate GitHub CLI?" → Type `L` (for Login in browser) → Press Enter
5. A browser window will open
6. Click "Authorize github" button
7. You'll be asked to confirm - click the button
8. Go back to Command Prompt - you should see "✓ Authentication complete"

✅ **DONE - Move to Step 7**

---

## Step 7: Clone Your First Repository (5 minutes)

### What it is:
Downloading your code from GitHub to your computer

### Setup:
1. Open Command Prompt
2. Type this command:
```
cd Desktop
```
3. Press Enter
4. Type this command:
```
git clone https://github.com/kooymansfinds/opencode.git
```
5. Press Enter
6. Wait for it to download (might take a minute)
7. When done, type:
```
cd opencode
```
8. Press Enter

✅ **DONE - Move to Step 8**

---

## Step 8: Install Project Dependencies (10 minutes)

### What it is:
Downloading all the libraries your projects need

### Setup:
1. In Command Prompt (already in the opencode folder from Step 7)
2. Type:
```
bun install
```
3. Press Enter
4. Wait for it to finish (this takes a few minutes)
5. You should see: "installed ✓" message

✅ **DONE - Move to Step 9**

---

## Step 9: Open Your Code in VSCode (2 minutes)

### Setup:
1. In Command Prompt (still in opencode folder)
2. Type:
```
code .
```
3. Press Enter
4. VSCode will open with your project
5. You can now see all your code files!

✅ **DONE - Move to Step 10**

---

## Step 10: Verify Everything Works (5 minutes)

### Checklist:
- [ ] VSCode is open with your code visible
- [ ] Command Prompt shows no errors
- [ ] You can see files and folders in VSCode
- [ ] No red error messages

### Test the setup:
1. In Command Prompt, type:
```
bun --version
```
2. Press Enter - should show a version

3. Type:
```
node --version
```
4. Press Enter - should show a version

5. Type:
```
git status
```
6. Press Enter - should show git information

✅ **IF ALL THESE WORK - YOU'RE DONE!**

---

## 🎉 You're All Set!

You now have:
✅ VSCode (code editor)  
✅ Git (version control)  
✅ Node.js (JavaScript runtime)  
✅ Bun (fast JavaScript runtime)  
✅ GitHub CLI (manage repos)  
✅ Your first repository cloned  
✅ All dependencies installed  

---

## Next Steps:

1. **Learn the basics:**
   - Open VSCode
   - Look at the files in your project
   - Try making small changes

2. **Use Copilot:**
   - Install the GitHub Copilot extension in VSCode (search "GitHub Copilot" in extensions)
   - Start getting AI assistance with your code

3. **Make your first commit:**
   ```
   git add .
   git commit -m "Initial setup"
   git push
   ```

---

## 🆘 Troubleshooting:

**Command not found error?**
- Close Command Prompt and open a new one
- Restart your computer

**Git clone fails?**
- Make sure you ran `gh auth login` first
- Check your internet connection

**Bun install takes too long?**
- Be patient, first install can take 5-10 minutes
- Don't close the window

**VSCode won't open?**
- Restart your computer
- Try typing `code` in Command Prompt again

---

## Questions?

If anything fails or doesn't make sense:
1. Note the error message
2. Screenshot it
3. Ask your AI assistant for help with the specific error

You've got this! 🚀