export ZSH=$HOME/.oh-my-zsh

zstyle ':omz:update' frequency 30

ZSH_THEME="robbyrussell"

plugins=(git node brew sudo history history-substring-search ssh-agent)

# Completion directories must be on fpath before oh-my-zsh runs compinit.
[[ -d ~/.grok/completions/zsh ]] && fpath=(~/.grok/completions/zsh $fpath)

source $ZSH/oh-my-zsh.sh

setopt noincappendhistory
setopt nosharehistory
setopt PROMPT_CR
setopt PROMPT_SP
export PROMPT_EOL_MARK=""

bindkey "^[[1~" beginning-of-line
bindkey "^[[4~" end-of-line
bindkey -s "^[OM" "^M"

export PATH="${HOME}/bin:${PATH}"

source ~/.shell_aliases

export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"
export LESSCHARSET=utf-8

export LS_OPTIONS='--color=auto'
export CLICOLOR='Yes'
export LSCOLORS=''

alias pythonserver="python3 -m http.server"
alias proxy="export https_proxy=http://127.0.0.1:6152;export http_proxy=http://127.0.0.1:6152"
alias mate=cot
alias hide='chflags hidden'
alias unhide='chflags nohidden'

h=()
if [[ -r ~/Library/Group\ Containers/YCKFLA6N72.app.elpass.macos.group/ssh_config ]]; then
  h=($h ${${${(@M)${(f)"$(cat ~/Library/Group\ Containers/YCKFLA6N72.app.elpass.macos.group/ssh_config)"}:#Host *}#Host }:#*[*?]*})
fi
if [[ $#h -gt 0 ]]; then
  zstyle ':completion:*:ssh:*' hosts $h
  zstyle ':completion:*:slogin:*' hosts $h
fi

# zstyle ':completion:*:ssh:*' hosts off

# fnm
command -v fnm >/dev/null && eval "$(fnm env --use-on-cd)"

[[ -d ~/.grok/bin ]] && export PATH="$HOME/.grok/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# Machine-specific settings that are not tracked in the repository.
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
