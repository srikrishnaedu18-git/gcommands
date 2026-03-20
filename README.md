# Git Shortcut System

A custom Git productivity toolkit built using **Bash shell scripting** for Linux terminals.

This project creates short terminal commands for common Git workflows so you do not have to repeatedly type long commands like:

```bash
git add .
git commit -m "message"
git push origin main
```

Instead, you can use shortcuts like:

```bash
ga
gc initial commit
gacp completed login module
gp
gcommands
```

---

## Features

### Core shortcuts
- `ga` -> `git add .` or `git add <files>`
- `gi` -> `git init`
- `gc <message>` -> `git commit -m "message"`
- `gcl <repo_url>` -> `git clone <repo_url>`
- `gs` -> `git status`
- `gss` -> `git status -s`
- `gl` -> `git log --oneline --graph --decorate --all`
- `gcommands` -> list all custom commands

### Push / Pull / Fetch
- `gp` -> smart push
- `gpo` -> `git push origin main`
- `gpuo` -> `git push -u origin main`
- `gpset [branch]` -> set upstream for a branch
- `gpl` -> smart pull
- `gplo` -> `git pull origin main`
- `gf` -> `git fetch`
- `gfa` -> `git fetch --all --prune`

### Branching
- `gb` -> `git branch`
- `gba` -> `git branch -a`
- `gbm` -> `git branch -M main`
- `gcb` -> show current branch
- `gch <branch>` -> `git checkout <branch>`
- `gchb <branch>` -> `git checkout -b <branch>`
- `gsw <branch>` -> `git switch <branch>`
- `gswb <branch>` -> `git switch -c <branch>`

### Combined helpers
- `gac <message>` -> `git add . && git commit -m "message"`
- `gcp <message>` -> `git commit -m "message" && smart push`
- `gacp <message>` -> `git add . && git commit -m "message" && smart push`
- `giacp <url> [message]` -> init + add + commit + branch main + set origin + first push

### Diff / Undo
- `gd` -> `git diff`
- `gds` -> `git diff --staged`
- `gunstage <file>` -> `git restore --staged <file>`
- `gdiscard <file>` -> `git restore <file>`
- `guncommit` -> `git reset --soft HEAD~1`
- `gundo` -> show safe undo help

### Remote
- `grm` -> `git remote -v`
- `grao <url>` -> `git remote add origin <url>`
- `gseto <url>` -> set origin if it exists, else add origin

### Stash
- `gstash` -> `git stash`
- `gstashp` -> `git stash pop`
- `gstashl` -> `git stash list`

---

## Files in this package

- `git-shortcuts-full.sh` -> the complete Bash script
- `README_FULL_SETUP.md` -> setup and usage guide

---

## Full setup from the start

### 1. Create your personal bin folder
```bash
mkdir -p ~/.local/bin
```

### 2. Copy the script into place
```bash
cp git-shortcuts-full.sh ~/.local/bin/git-shortcuts
```

Or manually create it:
```bash
nano ~/.local/bin/git-shortcuts
```

Then paste the full script content.

### 3. Make it executable
```bash
chmod +x ~/.local/bin/git-shortcuts
```

### 4. Create all shortcut command links
```bash
cd ~/.local/bin

ln -sf git-shortcuts ga
ln -sf git-shortcuts gi
ln -sf git-shortcuts gc
ln -sf git-shortcuts gcl
ln -sf git-shortcuts gp
ln -sf git-shortcuts gpo
ln -sf git-shortcuts gpuo
ln -sf git-shortcuts gpset
ln -sf git-shortcuts gpl
ln -sf git-shortcuts gplo
ln -sf git-shortcuts gf
ln -sf git-shortcuts gfa
ln -sf git-shortcuts gbm
ln -sf git-shortcuts gl
ln -sf git-shortcuts gb
ln -sf git-shortcuts gba
ln -sf git-shortcuts gcb
ln -sf git-shortcuts gch
ln -sf git-shortcuts gchb
ln -sf git-shortcuts gsw
ln -sf git-shortcuts gswb
ln -sf git-shortcuts gs
ln -sf git-shortcuts gss
ln -sf git-shortcuts gac
ln -sf git-shortcuts gcp
ln -sf git-shortcuts gacp
ln -sf git-shortcuts gd
ln -sf git-shortcuts gds
ln -sf git-shortcuts gunstage
ln -sf git-shortcuts gdiscard
ln -sf git-shortcuts guncommit
ln -sf git-shortcuts gundo
ln -sf git-shortcuts grm
ln -sf git-shortcuts grao
ln -sf git-shortcuts gseto
ln -sf git-shortcuts gstash
ln -sf git-shortcuts gstashp
ln -sf git-shortcuts gstashl
ln -sf git-shortcuts giacp
ln -sf git-shortcuts gcommands
```

### 5. Make it permanent
Add `~/.local/bin` permanently to your PATH:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.profile
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
```

Reload your shell:
```bash
source ~/.profile
source ~/.bashrc
hash -r
```

### 6. Verify
```bash
which ga
which gp
which gcommands
```

---

## Usage examples

### Add
```bash
ga
ga app.js
ga src/ README.md
```

### Commit
```bash
gc initial commit
gc fixed login validation bug
```

### Add + Commit
```bash
gac updated navbar design
```

### Commit + Push
```bash
gcp fixed footer bug
```

### Add + Commit + Push
```bash
gacp completed user dashboard
```

### Smart push
```bash
gp
```

### Set upstream manually
```bash
gpset
gpset feature-auth
```

### Branching
```bash
gb
gba
gcb
gsw main
gswb feature-login
```

### Undo helpers
```bash
gunstage app.js
gdiscard app.js
guncommit
gundo
```

### Help
```bash
gcommands
```

---

## Notes

- Most commands must be run inside a Git repository.
- `gi` and `gcl` can be run outside a repository.
- This setup stays permanent unless you remove the script, the symlinks, or the PATH line.

---

## Learning outcomes

This project demonstrates:

- Bash shell scripting
- Git automation
- Linux PATH configuration
- symbolic links
- CLI tool design
- developer productivity optimization

---

Mini Projects That Make My Life Easier • #1
