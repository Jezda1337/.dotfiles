# ~/.bashrc # # starship nice shell
eval "$(starship init bash)"

set -o vi

# running hyprland proper way
if uwsm check may-start && uwsm select; then
	exec systemd-cat -t uwsm_start uwsm start default
fi

# git tab completions
source "/usr/share/git/completion/git-completion.bash"

# fzf
[ -f ~/.fzf.bash ] && source ~/.fzf.bash
eval "$(fzf --bash)"

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
. "$HOME/.cargo/env"

alias igor='eval "$(ssh-agent -s)" && ssh-add ~/.ssh/eventpage'
alias radoje33='eval "$(ssh-agent -s)" && ssh-add ~/.ssh/radoje33'
alias exposeme="curl ifconfig.me"
copy() {
    pbcopy 2>/dev/null || wl-copy 2>/dev/null
}

export PATH="$PATH:/home/radoje/pkgs/alacritty/target/release:/home/radoje/pkgs/grim/build:/home/radoje/pkgs/yazi/target/release:/home/radoje/go/bin:$HOME/pkgs/eww/target/release/:$HOME/.local/bin/:$HOME/bin/"
export PATH="$PATH:/usr/lib/qt6/bin" # qmlls lsp
export MANPAGE='nvim +Man!'
#export npm_config_prefix="$HOME/.local"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH=$BUN_INSTALL/bin:$PATH

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"                   # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion" # This loads nvm bash_completion

# aliases
alias ls="exa --no-user --icons --sort=ext --long --header --git"
alias ls-t="exa --icons --long --tree --level=2"
alias tx="tmux new -s $1"
alias wow="WINEPREFIX=~/.wine-wow WINEESYNC=1 WINEFSYNC=1 DXVK_HUD=0 wine /home/radoje/Downloads/wow/'World of Warcraft 3.3.5a'/Wow.exe"

# exports
export BROWSER="zen-browser"
export EDITOR="nvim"
export PATH="$PATH:/home/radoje/pkgs/zig-x86_64-linux-0.17.1/"

# pnpm
export PNPM_HOME='/home/radoje/.local/share/pnpm'
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

# opencode
export PATH=/home/radoje/.opencode/bin:$PATH
