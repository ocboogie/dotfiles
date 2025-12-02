abbr -a ls lsd
abbr -a l 'lsd -aglF'

function multicd
    echo cd (string repeat -n (math (string length -- $argv[1]) - 1) ../)
end
abbr --add dotdot --regex '^\.\.+$' --function multicd

bind --mode insert \cp up-or-search
bind --mode insert \cn down-or-search
bind --mode insert \cr history-pager
bind --mode insert ctrl-space accept-autosuggestion

starship init fish | source
zoxide init fish | source
