source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
function fish_greeting
end

export EDITOR='nvim'

zoxide init fish | source
fzf --fish | source
mise activate fish | source
fish_add_path ~/.local/bin

# https://gist.github.com/josh-padnick/c90183be3d0e1feb89afd7573505cab3
if not pgrep -u $USER -x ssh-agent >/dev/null
    eval (ssh-agent -c -t 1h) >/dev/null
    set -Ux SSH_AUTH_SOCK $SSH_AUTH_SOCK
    set -Ux SSH_AGENT_PID $SSH_AGENT_PID
end
