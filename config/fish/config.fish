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

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/boogie/Downloads/google-cloud-sdk/path.fish.inc' ]
    . '/Users/boogie/Downloads/google-cloud-sdk/path.fish.inc'
end

alias glogin='gcloud auth login --brief --update-adc'

# Set editor to nvim
set -gx EDITOR nvim

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH
