# starship prompt
status --is-interactive; and source (starship init fish --print-full-init | psub)

# zoxide
zoxide init fish | source

# atuin history
if command -q atuin
    atuin init fish | source
end

# eza ls replacements
alias ls 'eza --icons --group-directories-first'
alias ll 'eza -l --icons --group-directories-first'
alias la 'eza -a --icons --group-directories-first'
alias lt 'eza --tree --icons'

# bat as pager
alias cat 'bat --paging=never'

# git niceties
alias lg 'lazygit'
alias gs 'git status'
alias gd 'git diff'
alias gco 'git checkout'

# convenience
alias fd 'fd -t f'
alias rg 'rg --smart-case'
