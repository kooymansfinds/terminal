# Windows 11 Troubleshooting Guide

## Common Issues and Solutions

### 1. "Command not found" errors

**Problem:** You type a command and get "is not recognized as an internal or external command"

**Solutions:**
- Close Command Prompt completely
- Open a NEW Command Prompt
- Try the command again
- If still failing, restart your computer
- After restart, try again

---

### 2. Git clone fails

**Problem:** `git clone` gives an error

**Cause:** Usually GitHub authentication not set up

**Solution:**
1. Open Command Prompt
2. Type: `gh auth login`
3. Press Enter
4. Follow the prompts
5. Try the clone command again

---

### 3. Bun install is very slow or stuck

**Problem:** `bun install` is taking forever

**Cause:** First install is always slow (5-15 minutes is normal)

**Solution:**
- Be patient, don't close the window
- Check your internet connection
- If it's been 20+ minutes, try Ctrl+C to stop, then run again

---

### 4. "Permission denied" errors

**Problem:** You get permission denied when trying to install something

**Solution:**
- Right-click Command Prompt
- Select "Run as Administrator"
- Try the command again

---

### 5. VSCode won't open

**Problem:** Nothing happens when you type `code`

**Solutions:**
1. Close Command Prompt
2. Restart your computer
3. Open Command Prompt again
4. Type: `code`
5. If still nothing, reinstall VSCode from https://code.visualstudio.com/

---

### 6. Git authentication failing

**Problem:** `git push` fails with authentication error

**Solution:**
1. Open Command Prompt
2. Type: `gh auth login`
3. Choose "HTTPS" when asked
4. Choose "Y" to authenticate Git
5. Choose "L" to login in browser
6. Complete the browser authentication
7. Try `git push` again

---

### 7. Node.js or npm not found after installation

**Problem:** You installed Node.js but it's not recognized

**Solution:**
1. Restart your computer (important!)
2. Open a new Command Prompt
3. Try: `node --version`
4. If still nothing, reinstall Node.js from https://nodejs.org/

---

### 8. Cannot clone because folder already exists

**Problem:** "fatal: destination path 'opencode' already exists"

**Solution:**
1. Delete the existing folder
2. Try cloning again

Or if you want to keep it:
1. Rename the existing folder
2. Clone with a different name: `git clone https://github.com/kooymansfinds/opencode.git opencode2`

---

### 9. "CRLF vs LF" warnings

**Problem:** Git warnings about line endings

**Solution:** (safe to ignore, but to fix:)
```
git config --global core.autocrlf true
```

---

### 10. PowerShell execution policy error

**Problem:** "cannot be loaded because running scripts is disabled"

**Solution:**
1. Right-click PowerShell
2. Select "Run as Administrator"
3. Type: `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`
4. Type: `Y` and press Enter
5. Try your command again

---

## Still stuck?

1. Note the exact error message
2. Take a screenshot
3. Ask your AI assistant with the specific error

You're not alone - these errors are common and fixable!