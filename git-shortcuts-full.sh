#!/usr/bin/env bash

set -e

cmd="$(basename "$0")"

need_git_repo() {
  git rev-parse --is-inside-work-tree >/dev/null 2>&1 || {
    echo "Error: not inside a Git repository."
    exit 1
  }
}

need_args() {
  if [ "$#" -eq 0 ]; then
    echo "Error: missing arguments."
    exit 1
  fi
}

current_branch() {
  git branch --show-current
}

has_upstream() {
  git rev-parse --abbrev-ref --symbolic-full-name '@{u}' >/dev/null 2>&1
}

smart_push() {
  local branch
  branch="$(current_branch)"

  if [ -z "$branch" ]; then
    echo "Error: could not detect current branch."
    exit 1
  fi

  if has_upstream; then
    git push
  else
    echo "No upstream set for '$branch'. Setting upstream to origin/$branch..."
    git push -u origin "$branch"
  fi
}

show_commands() {
  cat <<'EOF'
Available Git shortcut commands:

Core
  ga [files...]         -> git add [files...]   (no args = git add .)
  gi                    -> git init
  gc <message>          -> git commit -m "message"
  gcl <repo_url>        -> git clone <repo_url>
  gs                    -> git status
  gss                   -> git status -s
  gl                    -> git log --oneline --graph --decorate --all
  gcommands             -> show all shortcut commands

Push / Pull / Fetch
  gp                    -> smart push
                           - if upstream exists: git push
                           - if no upstream:    git push -u origin <current-branch>
  gpo                   -> git push origin main
  gpuo                  -> git push -u origin main
  gpset [branch]        -> git push -u origin <branch>
                           (no arg = current branch)
  gpl                   -> smart pull
                           - if upstream exists: git pull
                           - else friendly error
  gplo                  -> git pull origin main
  gf                    -> git fetch
  gfa                   -> git fetch --all --prune

Branching
  gb                    -> git branch
  gba                   -> git branch -a
  gbm                   -> git branch -M main
  gcb                   -> show current branch
  gch <branch>          -> git checkout <branch>
  gchb <branch>         -> git checkout -b <branch>
  gsw <branch>          -> git switch <branch>
  gswb <branch>         -> git switch -c <branch>

Combined helpers
  gac <message>         -> git add . && git commit -m "message"
  gcp <message>         -> git commit -m "message" && smart push
  gacp <message>        -> git add . && git commit -m "message" && smart push
  giacp <url> [message] -> git init + add + commit + branch main + set origin + push -u

Diff / Undo
  gd                    -> git diff
  gds                   -> git diff --staged
  gunstage <file>       -> git restore --staged <file>
  gdiscard <file>       -> git restore <file>
  guncommit             -> git reset --soft HEAD~1
  gundo                 -> show safe undo help

Remote
  grm                   -> git remote -v
  grao <url>            -> git remote add origin <url>
  gseto <url>           -> set origin if exists, else add origin

Stash
  gstash                -> git stash
  gstashp               -> git stash pop
  gstashl               -> git stash list
EOF
}

show_undo_help() {
  cat <<'EOF'
Safe undo options:

  guncommit
    -> Undo last commit but keep changes staged
       Runs: git reset --soft HEAD~1

  gunstage <file>
    -> Unstage a file
       Runs: git restore --staged <file>

  gdiscard <file>
    -> Discard unstaged changes in a file
       Runs: git restore <file>

Manual useful commands:
  git reset --soft HEAD~1
  git restore --staged <file>
  git restore <file>

Be careful:
  git reset --hard
    -> Permanently discards changes
EOF
}

case "$cmd" in
  ga)
    need_git_repo
    if [ "$#" -eq 0 ]; then
      git add .
    else
      git add "$@"
    fi
    ;;

  gi)
    git init
    ;;

  gc)
    need_git_repo
    need_args "$@"
    git commit -m "$*"
    ;;

  gcl)
    need_args "$@"
    git clone "$1"
    ;;

  gp)
    need_git_repo
    if [ "$#" -gt 0 ]; then
      git push "$@"
    else
      smart_push
    fi
    ;;

  gpo)
    need_git_repo
    git push origin main
    ;;

  gpuo)
    need_git_repo
    git push -u origin main
    ;;

  gpset)
    need_git_repo
    if [ "$#" -eq 0 ]; then
      branch="$(current_branch)"
      if [ -z "$branch" ]; then
        echo "Error: could not detect current branch."
        exit 1
      fi
      git push -u origin "$branch"
    else
      git push -u origin "$1"
    fi
    ;;

  gpl)
    need_git_repo
    if [ "$#" -gt 0 ]; then
      git pull "$@"
    else
      if has_upstream; then
        git pull
      else
        branch="$(current_branch)"
        echo "Error: no upstream set for current branch '${branch:-unknown}'."
        echo "Use: gpset"
        exit 1
      fi
    fi
    ;;

  gplo)
    need_git_repo
    git pull origin main
    ;;

  gf)
    need_git_repo
    git fetch
    ;;

  gfa)
    need_git_repo
    git fetch --all --prune
    ;;

  gbm)
    need_git_repo
    git branch -M main
    ;;

  gl)
    need_git_repo
    git log --oneline --graph --decorate --all
    ;;

  gb)
    need_git_repo
    git branch
    ;;

  gba)
    need_git_repo
    git branch -a
    ;;

  gcb)
    need_git_repo
    current_branch
    ;;

  gch)
    need_git_repo
    need_args "$@"
    git checkout "$1"
    ;;

  gchb)
    need_git_repo
    need_args "$@"
    git checkout -b "$1"
    ;;

  gsw)
    need_git_repo
    need_args "$@"
    git switch "$1"
    ;;

  gswb)
    need_git_repo
    need_args "$@"
    git switch -c "$1"
    ;;

  gs)
    need_git_repo
    git status
    ;;

  gss)
    need_git_repo
    git status -s
    ;;

  gac)
    need_git_repo
    need_args "$@"
    git add .
    git commit -m "$*"
    ;;

  gcp)
    need_git_repo
    need_args "$@"
    git commit -m "$*"
    smart_push
    ;;

  gacp)
    need_git_repo
    need_args "$@"
    git add .
    git commit -m "$*"
    smart_push
    ;;

  gd)
    need_git_repo
    git diff
    ;;

  gds)
    need_git_repo
    git diff --staged
    ;;

  gunstage)
    need_git_repo
    need_args "$@"
    git restore --staged "$@"
    ;;

  gdiscard)
    need_git_repo
    need_args "$@"
    git restore "$@"
    ;;

  guncommit)
    need_git_repo
    git reset --soft HEAD~1
    ;;

  gundo)
    show_undo_help
    ;;

  grm)
    need_git_repo
    git remote -v
    ;;

  grao)
    need_git_repo
    need_args "$@"
    git remote add origin "$1"
    ;;

  gseto)
    need_git_repo
    need_args "$@"
    if git remote get-url origin >/dev/null 2>&1; then
      git remote set-url origin "$1"
    else
      git remote add origin "$1"
    fi
    ;;

  gstash)
    need_git_repo
    git stash
    ;;

  gstashp)
    need_git_repo
    git stash pop
    ;;

  gstashl)
    need_git_repo
    git stash list
    ;;

  giacp)
    need_args "$@"
    repo_url="$1"
    shift

    if [ "$#" -eq 0 ]; then
      commit_msg="first commit"
    else
      commit_msg="$*"
    fi

    git init
    git add .
    git commit -m "$commit_msg"
    git branch -M main

    if git remote get-url origin >/dev/null 2>&1; then
      git remote set-url origin "$repo_url"
    else
      git remote add origin "$repo_url"
    fi

    git push -u origin main
    ;;

  gcommands)
    show_commands
    ;;

  *)
    echo "Unknown command: $cmd"
    echo
    show_commands
    exit 1
    ;;
esac
