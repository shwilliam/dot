PS1="%1~ %#"

# fns
function run_vim() {
  if [ $# -eq 0 ]
  # then
  #   command nvim -o `fzf`
  # else
  command nvim "$@"
  # fi
}

function current_time() {
  echo "$(date +'%H:%M:%S')"
}

# ls on navigate
function chpwd() {
  # run after cd
  emulate -L zsh
  clear
  current_time
  ls -aC
  echo
}

# sane defaults
HISTSIZE=10000
SAVEHIST=10000

autoload -U colors && colors
autoload -U promptinit && promptinit
autoload -U compinit
zstyle ':completion:*' menu select
zmodload zsh/complist
compinit
_comp_options+=(globdots)

setopt auto_cd
setopt multios
setopt prompt_subst

setopt auto_pushd
setopt pushd_ignore_dups
setopt pushdminus

setopt extended_history       # record timestamp of command in HISTFILE
setopt hist_expire_dups_first # delete duplicates first when HISTFILE size exceeds HISTSIZE
setopt hist_ignore_dups       # ignore duplicated commands history list
setopt hist_ignore_space      # ignore commands that start with space
setopt hist_verify            # show command with history expansion to user before running it
setopt share_history          # share command history data

# nvim
export EDITOR='nvim'
alias v=run_vim
alias vi=run_vim
alias vim=run_vim

eval "$(/opt/homebrew/bin/brew shellenv)"

# nvm
export NVM_DIR="$HOME/.nvm"
  [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
  [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"
