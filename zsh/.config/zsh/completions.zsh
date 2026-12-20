zstyle ':completion:*' menu no
zstyle ':completion:*' verbose yes
zstyle ':completion:*' complete-options true
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':completion:*:warnings' format '%F{red}no matches for: %d%f'
zstyle ':completion:*:options' description 'yes'
zstyle ':completion:*:options' auto-description '%d'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$XDG_CACHE_HOME/zsh/zcompcache"

zstyle ':fzf-tab:*' fzf-flags --height=50% --layout=reverse --border=rounded --preview-window=right:55%:wrap:border-left
zstyle ':fzf-tab:*' switch-group '<' '>'
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always --icons=auto $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'eza -1 --color=always --icons=auto $realpath'
zstyle ':fzf-tab:complete:(nvim|bat|eza|less):*' fzf-preview '[[ -d $realpath ]] && eza -1 --color=always --icons=auto $realpath || bat --color=always --style=numbers --line-range=:120 $realpath 2>/dev/null'
zstyle ':fzf-tab:complete:kill:argument-rest' fzf-preview 'ps -p $word -o pid,ppid,user,%cpu,%mem,cmd --no-headers'
zstyle ':fzf-tab:complete:mem:*' fzf-preview 'case "$word" in -*) mem --help 2>/dev/null ;; [0-9]*) mem --color -n "$word" 2>/dev/null ;; *) mem --color -n 10 "$word" 2>/dev/null ;; esac'
zstyle ':fzf-tab:complete:systemctl-*:*' fzf-preview 'SYSTEMD_COLORS=1 systemctl status $word 2>/dev/null || SYSTEMD_COLORS=1 systemctl --user status $word 2>/dev/null'
zstyle ':fzf-tab:complete:git-(checkout|switch):*' fzf-preview 'case "$group" in "modified file") git diff --color=always $word ;; *) git log --oneline --color=always -n 15 $word 2>/dev/null ;; esac'
zstyle ':fzf-tab:complete:git-(diff|add|restore):*' fzf-preview 'git diff --color=always $word 2>/dev/null || bat --color=always --style=numbers --line-range=:120 $realpath 2>/dev/null'
zstyle ':fzf-tab:complete:git-(show|log):*' fzf-preview 'git show --color=always --stat $word 2>/dev/null'
zstyle ':fzf-tab:complete:(pacman|paru):*' fzf-preview 'pacman -Qi $word 2>/dev/null || pacman -Si $word 2>/dev/null'

autoload -Uz bashcompinit && bashcompinit

if [[ -x "$HOME/.local/bin/aws_completer" ]]; then
  complete -C "$HOME/.local/bin/aws_completer" aws
elif (( $+commands[aws_completer] )); then
  complete -C "$commands[aws_completer]" aws
fi

for _cmd in agy sops age age-keygen tectonic disktree graphify vanish-cam kiro-cli libreget glance terminal-browser; do
  (( $+commands[$_cmd] )) && compdef _gnu_generic "$_cmd"
done
unset _cmd

comp-refresh() {
  local comp_dir="${ZDOTDIR:-$HOME/.config/zsh}/completions"
  mkdir -p "$comp_dir"

  (( $+commands[kubectl] ))  && kubectl completion zsh > "$comp_dir/_kubectl"
  (( $+commands[k9s] ))      && k9s completion zsh > "$comp_dir/_k9s"
  (( $+commands[uv] ))       && uv generate-shell-completion zsh > "$comp_dir/_uv"
  (( $+commands[uvx] ))      && uvx --generate-shell-completion zsh > "$comp_dir/_uvx"
  (( $+commands[gitleaks] )) && gitleaks completion zsh > "$comp_dir/_gitleaks"
  (( $+commands[zellij] ))   && zellij setup --generate-completion zsh > "$comp_dir/_zellij"
  (( $+commands[bw] ))       && bw completion --shell zsh > "$comp_dir/_bw"
  (( $+commands[dive] ))     && dive completion zsh > "$comp_dir/_dive"
  (( $+commands[xh] ))       && xh --generate complete-zsh > "$comp_dir/_xh"
  (( $+commands[trip] ))     && trip --generate zsh > "$comp_dir/_trip"
  (( $+commands[zlib] ))     && zlib completion zsh > "$comp_dir/_zlib"

  rm -f "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump"*
  autoload -Uz compinit
  compinit -d "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump"
  zcompile "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump"
  echo "Refreshed Zsh completions and zcompdump."
}
