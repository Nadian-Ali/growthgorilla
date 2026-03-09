# How to Package for PM Handoff

Quick guide to creating a clean ZIP file for your PM.

---

## ✅ Pre-Flight Checklist

Before zipping, complete these steps:

1. **Review HANDOFF_CHECKLIST.md** - Make sure everything is ready
2. **Test locally** - Run frontend & backend to confirm it works
3. **Clean artifacts** - Remove build files and caches (see below)

---

## 🧹 Clean Build Artifacts

### Windows (PowerShell)
```powershell
# From project root directory

# Remove frontend build and dependencies (PM will reinstall)
Remove-Item -Recurse -Force frontend\node_modules -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force frontend\dist -ErrorAction SilentlyContinue

# Remove Python cache files
Get-ChildItem -Path . -Include __pycache__ -Recurse -Force | Remove-Item -Force -Recurse
Get-ChildItem -Path . -Filter "*.pyc" -Recurse -Force | Remove-Item -Force
```

### Mac/Linux (Terminal)
```bash
# From project root directory

# Remove frontend build and dependencies
rm -rf frontend/node_modules
rm -rf frontend/dist

# Remove Python cache files
find . -type d -name "__pycache__" -exec rm -rf {} +
find . -type f -name "*.pyc" -delete
```

---

## 📦 Create ZIP File

### Windows (File Explorer)
1. Open File Explorer
2. Navigate to parent folder containing `GrowthGorilla`
3. Right-click on `GrowthGorilla` folder
4. Select "Send to" → "Compressed (zipped) folder"
5. Rename to: `GrowthGorilla-Frontend-2026-03-09.zip`

### Windows (PowerShell)
```powershell
# From parent directory of GrowthGorilla
Compress-Archive -Path .\GrowthGorilla -DestinationPath .\GrowthGorilla-Frontend-2026-03-09.zip
```

### Mac (Finder)
1. Open Finder
2. Navigate to parent folder containing `GrowthGorilla`
3. Right-click on `GrowthGorilla` folder
4. Select "Compress GrowthGorilla"
5. Rename to: `GrowthGorilla-Frontend-2026-03-09.zip`

### Mac/Linux (Terminal)
```bash
# From parent directory of GrowthGorilla
zip -r GrowthGorilla-Frontend-2026-03-09.zip GrowthGorilla \
  -x "*/node_modules/*" \
  -x "*/dist/*" \
  -x "*/__pycache__/*" \
  -x "*.pyc" \
  -x "*/.git/*" \
  -x "*/.DS_Store"
```

---

## 🔍 Verify ZIP Contents

After creating ZIP, verify it contains:

### ✅ Should Include
- All source code folders: `frontend/`, `backend/`, `docs/`
- Documentation: `*.md` files (`readme.md`, `CLAUDE.md`, `PM_QUICKSTART.md`, etc.)
- Config files: `package.json`, `requirements.txt`, `.env.example` files
- Build scripts: `vite.config.js`, `dockerfile`, `deploy.bat`
- All feature folders with components, styles, data, hooks, types, READMEs

### ❌ Should NOT Include
- `node_modules/` folder (too large, PM reinstalls)
- `frontend/dist/` folder (build artifacts)
- `__pycache__/` folders (Python cache)
- `.env` files with real secrets (only `.env.example` and `.env.development` included)
- `.git/` folder (unless PM explicitly needs version history)
- `.DS_Store`, `Thumbs.db` (OS files)

---

## 📏 Check ZIP Size

**Expected size:** ~500KB - 5MB (without node_modules)

If ZIP is larger than 10MB, you likely included:
- `node_modules/` - Delete and re-zip
- `.git/` folder - Remove and re-zip
- Large binary files - Investigate and remove

---

## ✉️ Send to PM

### Email
- Attach ZIP file if under 25MB
- Use Google Drive/Dropbox/OneDrive for larger files

### Cloud Storage
1. Upload to shared drive (Google Drive, Dropbox, OneDrive)
2. Set permissions: "Anyone with link can view"
3. Copy shareable link
4. Send link in email using template from `HANDOFF_CHECKLIST.md`

### Slack/Teams
- Upload ZIP directly to channel
- Or share cloud storage link

---

## 🧪 Test the ZIP (Recommended)

Before sending to PM, extract and test:

1. **Extract ZIP to temp location:**
   ```bash
   # Extract to a test folder
   unzip GrowthGorilla-Frontend-2026-03-09.zip -d /tmp/test-handoff
   ```

2. **Follow PM_QUICKSTART.md setup:**
   ```bash
   cd /tmp/test-handoff/GrowthGorilla/frontend
   npm install
   npm run dev
   ```

3. **Verify it works:**
   - Frontend starts without errors
   - Can navigate to http://localhost:5173
   - All feature routes load

4. **If successful:** ZIP is good to send! ✅

5. **If failed:** Fix issues, clean, re-zip, test again

---

## 📋 Final Steps

1. ✅ Clean build artifacts
2. ✅ Create ZIP file
3. ✅ Verify ZIP contents
4. ✅ Check ZIP size
5. ✅ Test ZIP extraction and setup (optional but recommended)
6. ✅ Send to PM with handoff email (see `HANDOFF_CHECKLIST.md`)
7. ✅ Confirm PM received and can extract

---

## 🆘 Troubleshooting

### ZIP file is huge (>100MB)
- You included `node_modules/` - delete and re-zip
- Use exclusion flags when zipping (see terminal commands above)

### ZIP extraction fails
- File corrupted during upload - re-upload
- Try different compression format (.tar.gz, .7z)

### PM can't run after extraction
- Verify PM followed `PM_QUICKSTART.md` setup steps
- Check that `.env.development` files are included
- Ensure `package.json` and `requirements.txt` are in ZIP

---

**Naming Convention:**
`GrowthGorilla-Frontend-YYYY-MM-DD.zip`

Example: `GrowthGorilla-Frontend-2026-03-09.zip`

**Ready to zip? Run the clean commands above, then create your ZIP!** 📦
