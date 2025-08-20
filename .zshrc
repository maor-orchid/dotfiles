if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
 source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
# Clone antidote if necessary.
[[ -d $HOME/.antidote ]] ||
  git clone --depth=1 https://github.com/mattmc3/antidote ${HOME}/.antidote

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.


##################
#    EXPORTS    ##
##################
export BAT_THEME=tokyonight_night
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$HOME/.dotnet/tools:$HOME/bin:$PYENV_ROOT/bin:$HOME/.jenv/bin:/opt/homebrew/opt/curl/bin:$PATH:/Users/maor/.local/bin"
export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=245,underline,bold"
export HISTFILE=~/.zsh_history
export HISTSIZE=100000
export SAVEHIST=100000
export ZSH_TMUX_AUTOSTART=true
export ZSH_TMUX_AUTOQUIT=false
export PYTHON_CONFIGURE_OPTS="--enable-shared --enable-loadable-sqlite-extensions"
# export DOCKER_COMPLETION_SHOW_CONTAINER_IDS=yes
# export LS_COLORS="$(vivid generate one-dark)"

export HOME_CONF="$HOME/.config"

. ${HOME_CONF}/aliases.sh
. ${HOME_CONF}/functions.sh
. ${HOME_CONF}/.secrets

##################
#  Key Bindings ##
##################
# History substring search keys
bindkey "$terminfo[kcuu1]" history-substring-search-up
bindkey "$terminfo[kcud1]" history-substring-search-down
bindkey "^[[A" history-substring-search-up
bindkey "^[[B" history-substring-search-down

# Word navigation
bindkey '^[[1;5D' backward-word
bindkey '^[[1;5C' forward-word

# Line navigation
bindkey "^[[H" beginning-of-line
bindkey "^[[F" end-of-line

# URL magic handling
autoload -U url-quote-magic
zle -N self-insert url-quote-magic
expand_wildcard_commands=(scp ssh rsync)
zstyle -e :urlglobber url-other-schema \
'[[ (($expand_wildcard_commands[(I)$words[1]])) ]] && reply=("*") || reply=(http https ftp rsync)'


##################
#  Zsh options  ##
##################
setopt complete_in_word        # Complete in word instead of at end
setopt magic_equal_subst       # Perform filename expansion for arguments of the form 'var=val'
setopt hist_ignore_all_dups    # Remove older duplicate entries from history
setopt hist_reduce_blanks      # Remove superfluous blanks from history items
setopt inc_append_history      # Save history entries as soon as they are entered
setopt share_history           # Share history between different instances of the shell
setopt auto_cd                 # cd by typing directory name if it's not a command
setopt correct                 # Autocorrect commands
setopt auto_list               # Automatically list choices on ambiguous completion
setopt auto_menu               # Automatically use menu completion
setopt complete_aliases        # Complete aliases

# Load zsh modules
zmodload zsh/terminfo

##################
#   Functions   ##
##################
# Autoload functions you might want to use with antidote.
# ZFUNCDIR=$HOME/functions/
# fpath=($ZFUNCDIR $fpath)
# autoload -Uz $fpath[1]/*(.:t)

##################
#    ZSTYLES    ##
##################
[[ -e $HOME/.zstyles ]] && source $HOME/.zstyles

##################
#    PLUGINS    ##
##################
# Load plugins with antidote
source $HOME/.antidote/antidote.zsh
antidote load

##################
#      FZF      ##
##################
# Load FZF integration if available
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# FZF options
export FZF_DEFAULT_OPTS='--tiebreak=end'
export FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS \
  --highlight-line \
  --ansi \
  --color=bg+:#2e3c64 \
  --color=bg:#1f2335 \
  --color=border:#29a4bd \
  --color=fg:#c0caf5 \
  --color=gutter:#1f2335 \
  --color=header:#ff9e64 \
  --color=hl+:#2ac3de \
  --color=hl:#2ac3de \
  --color=info:#545c7e \
  --color=marker:#ff007c \
  --color=pointer:#ff007c \
  --color=prompt:#2ac3de \
  --color=query:#c0caf5:regular \
  --color=scrollbar:#29a4bd \
  --color=separator:#ff9e64 \
  --color=spinner:#ff007c \
"

# Set FZF command based on available tools
if type fd &> /dev/null; then
	export FZF_DEFAULT_COMMAND="fd --type file --color=always"
	export FZF_DEFAULT_OPTS="${FZF_DEFAULT_OPTS} --ansi"
elif type rg &> /dev/null; then
	export FZF_DEFAULT_COMMAND='rg -p ~/.gitignore -g ""'
fi
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"


##################
#    TOOL INIT   ##
##################
# Initialize development environment tools
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"
eval "$(jenv init -)"
eval "$(zoxide init --cmd cd zsh)"

##################
#   COMPLETION   ##
##################
# Load and optimize completions
autoload -Uz compinit && compinit
if [[ ! ~/.zcompdump.zwc -nt ~/.zcompdump ]]; then
  zcompile -R -- ~/.zcompdump.zwc ~/.zcompdump
fi


##################
#      P10K     ##
##################
# Load Powerlevel10k configuration
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Performance tweaks
# unset ZSH_AUTOSUGGEST_USE_ASYNC
