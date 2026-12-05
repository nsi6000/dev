
# Set default editor
export EDITOR=nvim
export VISUAL=nvim

# Colored prompt: user@host:current_dir$
PS1='> '

# Add neovim to path
export PATH="$PATH:/opt/nvim/bin"
export PATH="$PATH:/root/.local/bin"

# Enable color support for ls and grep
if [ -x /usr/bin/dircolors ]; then
    eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
fi

# Common aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'
alias v='nvim'
alias vf='nvim $(fzf)'
