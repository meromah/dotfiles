#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='\u@\h:\w\$ '

##### custom below

# if [ -z "$SSH_AUTH_SOCK" ] || ! ssh-add -l >/dev/null 2>&1; then
#   eval "$(ssh-agent -s)"
# fi
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
ssh-add ~/.ssh/github_meromah

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize
PROMPT_COMMAND='printf "%*s\n" "$COLUMNS" "" | tr " " "-"'


# opening nvim as root/sudo
export SUDO_EDITOR='nvim'
# Default editor for git (commit msgs, rebase), lazygit, crontab, etc. — otherwise falls back to nano
export EDITOR='vim'
export VISUAL='vim'

sudoedit() {
    sudo -e "$1"
}

export PATH=$PATH:"/home/meromah/bin"
if [ -z "$TMUX" ]; then
    tmux attach || tmux new
fi

# ./bin/term_info_script.sh

force_color_prompt=yes

export PATH="$PATH:/home/forc/bin"

export PATH="$PATH:/home/forc/.local/bin"

export PATH="$PATH:/opt/mongodb/bin"
alias lg=lazygit
alias open=xdg-open

# Homebrew (Linuxbrew)
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
