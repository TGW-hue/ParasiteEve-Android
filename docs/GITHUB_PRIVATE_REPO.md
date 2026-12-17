# Private GitHub repository setup

Repository name: `ParasiteEve-Android`  
Visibility: **Private**  
Default branch: `main`

## Create the empty repository

On GitHub, create a new repository named `ParasiteEve-Android`, select **Private**,
and do not initialize it with a README, license or `.gitignore` (these already
exist in this source tree).

## Push this source tree from Windows PowerShell

Run from the repository root. If Git has no identity configured on this PC,
set the name and email you actually use for GitHub first:

```powershell
git config user.name "YOUR NAME"
git config user.email "YOUR GITHUB EMAIL"
git init -b main
git add -A
git status --short
git commit -m "Prepare Parasite Eve HD Android 1.0.0"
git remote add origin https://github.com/YOUR-ACCOUNT/ParasiteEve-Android.git
git push -u origin main
```

Review `git status --short` before committing. The root `.gitignore` excludes
build outputs, local SDK configuration, signing keys, APKs and user game data.
Never force-push over an existing repository history. If the remote repository
already contains commits, stop and reconcile the histories first.

A private repository is not a license grant. Preserve all third-party notices
and resolve any applicable sharing permissions before adding collaborators or
making the repository public.
