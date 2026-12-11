function fish_prompt
    # Mimics bash PS1='\u@\h:\w\$ '
    set -l sym '$'
    fish_is_root_user; and set sym '#'
    set -l cwd (string replace -r "^$HOME(/|\$)" '~$1' -- $PWD)
    echo -n (whoami)@(prompt_hostname):$cwd$sym' '
end
