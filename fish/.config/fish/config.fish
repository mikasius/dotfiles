if status is-interactive
    # Commands to run in interactive sessions can go here
end

set fish_greeting

# Set default version of NodeJS to LTS, get from .nvmrc
if command -q nvm
    nvm use &> /dev/null
end
set -gx NVM_SYMLINK_CURRENT true

# rvm default

set -gx ANDROID_HOME $HOME/Android/Sdk
fish_add_path $ANDROID_HOME/emulator
fish_add_path $ANDROID_HOME/tools
fish_add_path $ANDROID_HOME/tools/bin
fish_add_path $ANDROID_HOME/platform-tools

fish_add_path $HOME/.cargo/bin

set -gx XDG_DATA_DIRS /var/lib/flatpak/exports/share:$HOME/.local/share/flatpak/exports/share

# Useful aliases
alias ll="ls -lh"
alias la="ls -lah"
alias gs="git status"
alias ga="git add"
alias gc="git commit"
alias gp="git push"
alias gl="git log --oneline -20"
alias gpl="git pull"
alias gb="git branch"
alias gco="git checkout"
alias vim="nvim"
alias vi="nvim"

# Functions
function mkcd
    mkdir -p $argv[1]
    and cd $argv[1]
end

# Quick navigation
abbr -a .. "cd .."
abbr -a ... "cd ../.."
abbr -a .... "cd ../../.."
