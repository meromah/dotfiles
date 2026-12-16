## Self-contained fish config (inlined from cachyos-fish-config so package
## updates can't change shell behaviour). done.fish lives in conf.d/.

## Environment
# Format man pages
set -x MANROFFOPT "-c"
set -x MANPAGER "sh -c 'col -bx | bat -l man -p'"

# Settings for https://github.com/franciscolourenco/done
set -g __done_min_cmd_duration 10000
set -g __done_notification_urgency_level low

# Common directories for executables
fish_add_path ~/.local/bin ~/.cargo/bin ~/Applications/depot_tools

# Homebrew (Linuxbrew): node, npm, pnpm, pm2
fish_add_path -g /home/linuxbrew/.linuxbrew/bin /home/linuxbrew/.linuxbrew/sbin

## ssh-agent: use the systemd user agent unless the inherited socket is alive
set -eU SSH_AUTH_SOCK
if not test -S "$SSH_AUTH_SOCK"
    set -l sock /run/user/(id -u)/ssh-agent.socket
    test -S $sock; and set -gx SSH_AUTH_SOCK $sock
end

# History with timestamps
function history
    builtin history --show-time='%F %T ' $argv
end

function backup --argument filename
    cp $filename $filename.bak
end

## Aliases
alias la='eza -a --color=always --group-directories-first --icons=always'
alias ll='eza -l --color=always --group-directories-first --icons=always'
alias lt='eza -aT --color=always --group-directories-first --icons=always'
alias l.="eza -a | grep -e '^\.'"

alias grubup="sudo grub-mkconfig -o /boot/grub/grub.cfg"
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'

# My override (kept last so it wins)
alias ls='eza -alg --color=never --group-directories-first --icons=always'

set -gx EDITOR nvim
set -gx SUDO_EDITOR nvim
set -g fish_greeting

# # shpool related configuations
# if status is-interactive; and not set -q SHPOOL_SESSION_NAME; and not set -q TMUX; and command -q shpool
#     set -l name (shpool list 2>/dev/null | awk '$NF == "disconnected" { print $1; exit }')
#     if test -z "$name"
#         # lowest free number: 1, 2, ...
#         set -l used (shpool list 2>/dev/null | awk 'NR > 1 { print $1 }')
#         set -l n 1
#         while contains -- $n $used
#             set n (math $n + 1)
#         end
#         set name $n
#     end
#     # close the terminal on success; stay in this shell if attach fails
#     shpool attach $name; and exit
# end
