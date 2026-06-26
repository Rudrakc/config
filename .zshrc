# Path to Oh My Zsh installation
export ZSH="$HOME/.oh-my-zsh"
autoload -Uz compinit && compinit
# Starship prompt
eval "$(starship init zsh)"

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git zsh-autosuggestions zsh-syntax-highlighting zsh-completions)

source $ZSH/oh-my-zsh.sh

# User configuration

# Better history settings
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS
setopt HIST_SAVE_NO_DUPS
setopt SHARE_HISTORY

# Zsh autosuggestions styling
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#5f5f87'
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# Case insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

export PATH="$PATH:$HOME/.local/bin:$HOME/Library/Python/3.9/bin"

# Added by SSH Manager
export PATH="$PATH:$HOME/bin"

eval "$(starship init zsh)"

# Git alias to move last commit to a new branch from origin/main
alias git-move-commit='git_move_commit_to_new_branch'
git_move_commit_to_new_branch() {
  if [ -z "$1" ]; then
    echo "Usage: git-move-commit <new-branch-name>"
    return 1
  fi

  local new_branch="$1"
  local commit_sha=$(git rev-parse HEAD)
  local current_branch=$(git branch --show-current)

  echo "Moving commit $commit_sha from branch '$current_branch' to new branch '$new_branch'"
  echo ""

  # Reset current branch (remove the commit)
  git reset --hard HEAD~1

  # Fetch latest from origin
  git fetch origin

  # Create new branch from origin/main
  git checkout -b "$new_branch" origin/main

  # Cherry-pick the commit
  git cherry-pick "$commit_sha"

  echo ""
  echo "Done! Commit moved to new branch '$new_branch'"
  echo "You can now push with: git push -u origin $new_branch"
}

eval "$(fzf --zsh)"

# -- Use fd instead of fzf --

export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exclude .git"

# Use fd (https://github.com/sharkdp/fd) for listing path candidates.
# - The first argument to the function ($1) is the base path to start traversal
# - See the source code (completion.{bash,zsh}) for the details.
_fzf_compgen_path() {
  fd --hidden --exclude .git . "$1"
}

# Use fd to generate the list for directory completion
_fzf_compgen_dir() {
  fd --type=d --hidden --exclude .git . "$1"
}

# --- setup fzf theme (Tokyo Night inspired) ---
export FZF_DEFAULT_OPTS="
  --height 60%
  --layout=reverse
  --border rounded
  --preview-window 'right:60%:wrap'
  --info=inline
  --multi
  --color=fg:#c8d3f5,bg:-1,hl:#ff966c
  --color=fg+:#c8d3f5,bg+:#2f334d,hl+:#ff966c
  --color=info:#82aaff,prompt:#86e1fc,pointer:#86e1fc
  --color=marker:#c3e88d,spinner:#c3e88d,header:#c3e88d
  --color=gutter:-1,border:#589ed7
  --prompt='▶ '
  --pointer='◆'
  --marker='✓'"

# ---- Eza (better ls) -----
alias ls="eza --icons=always --group-directories-first"
alias ll="eza -l --icons=always --group-directories-first --git"
alias la="eza -la --icons=always --group-directories-first --git"
alias lt="eza --tree --level=2 --icons=always --group-directories-first"
alias lta="eza --tree --level=2 --icons=always --group-directories-first -a"
alias l="eza -lah --icons=always --group-directories-first --git --color=always"

# ---- Zoxide (better cd) ----
eval "$(zoxide init zsh)"
# alias cd="z"

# ---- Better aliases ----
alias vim="nvim"
export CLAUDE_CODE_NO_FLICKER=1
alias claude="command claude --dangerously-skip-permissions --dangerously-load-development-channels server:claude-peers"
alias claudex="command claude"
alias wsc='wt switch --create -x claude'
alias c='clear'
# Starship prompt
eval "$(starship init zsh)"
alias cat="bat --style=auto" 2>/dev/null || alias cat="cat"
alias grep="rg" 2>/dev/null || alias grep="grep --color=auto"
alias find="fd" 2>/dev/null || alias find="find"

# Git aliases
alias gs="git status"
alias ga="git add"
alias gaa="git add --all"
alias gc="git commit"
alias gcm="git commit -m"
alias gp="git push"
alias gl="git pull origin \$(git branch --show-current)"
alias gd="git diff"
alias gco="git checkout"
alias glog="git log --oneline --graph --decorate"

# Pull latest staging into current branch
alias gps="git fetch origin staging && git merge origin/staging"

# Quick directory navigation
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias -- -="cd -"

# System
alias reload="source ~/.zshrc"
alias zshconfig="$EDITOR ~/.zshrc"
alias starconfig="$EDITOR ~/.config/starship.toml"

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
export PATH="$HOME/.rd/bin:$PATH"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# pnpm
export PNPM_HOME="/Users/rudrachauhan/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# Auto-switch gh account based on directory
_gh_account_switch() {
  case "$PWD" in
    */EmergentBase|*/EmergentBase/*)
      gh auth switch --user rudraaz 2>/dev/null
      ;;
    *)
      gh auth switch --user Rudrakc 2>/dev/null
      ;;
  esac
}
add-zsh-hook chpwd _gh_account_switch
_gh_account_switch  # also run on shell startup (e.g. new IDE terminals)

# @emergentbase GitHub Packages auth (npm registry, e.g. @emergentbase/design-system).
# Always resolves the rudraaz token (the account that holds read:packages),
# regardless of which account _gh_account_switch made active. Lets `yarn install`
# authenticate without manually exporting this each session. Respects a value
# already set (CI / inherited subshell).
export GH_PACKAGES_TOKEN="${GH_PACKAGES_TOKEN:-$(gh auth token --user rudraaz 2>/dev/null)}"

if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi
