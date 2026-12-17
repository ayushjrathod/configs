# ─── History (this is what autosuggestions learn from) ────────────────
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_ALL_DUPS HIST_REDUCE_BLANKS HIST_VERIFY SHARE_HISTORY

# ─── Completion engine ────────────────────────────────────────────────
# Arch's zsh already has /usr/share/zsh/site-functions in $fpath, so
# zsh-completions (compdefs for docker, pacman extras, etc.) is picked up
# automatically once installed.
autoload -Uz compinit
compinit

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}%d%f'
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ~/.cache/zsh/zcompcache

setopt AUTO_CD AUTO_MENU COMPLETE_IN_WORD ALWAYS_TO_END EXTENDED_GLOB

# Shift-Tab cycles the completion menu backwards; Tab forwards.
bindkey '^[[Z' reverse-menu-complete

# ─── Env ──────────────────────────────────────────────────────────────
export PATH="$HOME/.local/bin:$PATH"

export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# opencode
export PATH=/home/ayra/.opencode/bin:$PATH

# Google Cloud CLI
export PATH="$HOME/google-cloud-sdk/bin:$PATH"
if [[ -f "$HOME/google-cloud-sdk/completion.zsh.inc" ]]; then
  source "$HOME/google-cloud-sdk/completion.zsh.inc"
fi

# ─── Aliases ──────────────────────────────────────────────────────────
alias ls='ls --color=auto'
alias grep='grep --color=auto'

# claude code alias to manage multiple accounts
alias claude-per='CLAUDE_CONFIG_DIR=$HOME/.claude-per /home/ayra/.local/bin/claude'
alias claude-dd='CLAUDE_CONFIG_DIR=$HOME/.claude-dd /home/ayra/.local/bin/claude'
alias claude="echo 'Use claude-per or claude-dd'"

PROMPT='%n@%m:%~ %# '

# ─── Fish-style inline history suggestions ────────────────────────────
if [[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
  ZSH_AUTOSUGGEST_STRATEGY=(history completion)
  ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=40
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

  # Ctrl-Space  -> accept whole suggestion
  # Alt-Enter   -> accept and run it
  # Ctrl-f      -> accept one word (Alt-f moves by word)
  bindkey '^ '   autosuggest-accept
  bindkey '^[^M' autosuggest-execute
  bindkey '^f'   autosuggest-accept-word
fi

# ─── fzf-tab: turns the completion menu into a fuzzy picker ───────────
if [[ -f /usr/share/zsh/plugins/fzf-tab/fzf-tab.zsh ]]; then
  zstyle ':completion:*' fzf-search-display true
  source /usr/share/zsh/plugins/fzf-tab/fzf-tab.zsh

  zstyle ':fzf-tab:*' fzf-flags --height=60% --border --info=inline
  zstyle ':fzf-tab:*' fzf-bindings 'tab:accept'
  zstyle ':fzf-tab:*' continuous-trigger '/'
  # live preview for cd / ls-style file arguments
  zstyle ':fzf-tab:complete:(cd|ls|cat|bat|nvim|vim|code):*' fzf-preview \
    'ls -la --color=always $realpath 2>/dev/null || echo $realpath'
  zstyle ':fzf-tab:complete:systemctl-*:*' fzf-preview \
    'systemctl status --no-pager $word 2>/dev/null'
fi

# ─── Syntax highlighting — MUST be sourced last ───────────────────────
if [[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi
