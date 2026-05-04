# Push to GitHub Repository

Once Git is installed, run these commands in PowerShell (in the `todo_app` folder):

## Step 1: Configure Git (first time only)
```powershell
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

## Step 2: Initialize Git Repository
```powershell
git init
```

## Step 3: Add All Files
```powershell
git add .
```

## Step 4: Create Initial Commit
```powershell
git commit -m "Initial commit: Daily housemaid task scheduler app"
```

## Step 5: Add Remote Repository
```powershell
git remote add origin https://github.com/ranjith734735/day-to-day-task.git
```

## Step 6: Rename Branch to Main (if needed)
```powershell
git branch -M main
```

## Step 7: Push to GitHub
```powershell
git push -u origin main
```

---

## Note:
- You may need to authenticate with GitHub
- If prompted for credentials, use:
  - **Username**: Your GitHub username
  - **Password**: A GitHub Personal Access Token (create one at https://github.com/settings/tokens)

---

## Quick Commands (All at Once)
If you want to run all at once, copy and paste:

```powershell
git init; `
git add .; `
git commit -m "Initial commit: Daily housemaid task scheduler app"; `
git remote add origin https://github.com/ranjith734735/day-to-day-task.git; `
git branch -M main; `
git push -u origin main
```

---

**Repository:** https://github.com/ranjith734735/day-to-day-task

Good luck! 🚀
