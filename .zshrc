if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
 source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"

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
export EDITOR=nvim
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
# source $HOME/.antidote/antidote.zsh
# antidote load
## Zinit-based plugin loading (migrated from .zsh_plugins.txt)

# --- Core helpers / completion utils ---

# ez-compinit (you can later switch your compinit calls to use it if you want)
zi light mattmc3/ez-compinit

# --- Oh My Zsh plugins (via OMZ:: snippets, no OMZ install needed) ---

zi snippet OMZ::plugins/sudo
zi snippet OMZ::plugins/ssh
zi snippet OMZ::plugins/docker
zi snippet OMZ::plugins/docker-compose
zi snippet OMZ::plugins/fancy-ctrl-z
zi snippet OMZ::plugins/ssh-agent

# sunlei/zsh-ssh, specific file
zi ice pick"zsh-ssh.zsh"
zi light sunlei/zsh-ssh

# --- Theme: powerlevel10k ---

# p10k theme repo; works with your existing p10k instant prompt and ~/.p10k.zsh
zi ice depth"1"
zi light romkatv/powerlevel10k

# --- Tools ---

# fzf-tab integration
zi light Aloxaf/fzf-tab

# --- Lazy-loaded plugins ---

# fast-syntax-highlighting (Antidote had kind:defer)
# zi ice wait lucid
# zi light zdharma-continuum/fast-syntax-highlighting
#
zinit ice as"program" from"gh-r" pick"zsh-patina-*/zsh-patina" atload'eval "$(zsh-patina activate)"'
zinit light michel-kraemer/zsh-patina

# zsh-autopair (also kind:defer)
zi ice wait lucid
zi light hlissner/zsh-autopair

# --- Final plugins (completions & helpers) ---

# Extra completions
zi light zsh-users/zsh-completions

# Autosuggestions (you already configure ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE above)
# zi light zsh-users/zsh-autosuggestions
# Autosuggestions
zinit wait lucid atload'_zsh_autosuggest_start' light-mode for \
    zsh-users/zsh-autosuggestions

# History substring search (matches your keybindings)
zi light zsh-users/zsh-history-substring-search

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
#   COMPLETION   ##
##################
# Load and optimize completions FIRST (before tools that add completions)
autoload -Uz compinit && compinit
if [[ ! ~/.zcompdump.zwc -nt ~/.zcompdump ]]; then
  zcompile -R -- ~/.zcompdump.zwc ~/.zcompdump
fi

##################
#    TOOL INIT   ##
##################
# Initialize development environment tools AFTER compinit
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"
eval "$(jenv init -)"

# Initialize zoxide AFTER compinit to ensure completions work
# Using --cmd cd to hijack the cd command
eval "$(zoxide init --cmd cd zsh)"


##################
#      P10K     ##
##################
# Load Powerlevel10k configuration
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Performance tweaks
# unset ZSH_AUTOSUGGEST_USE_ASYNC

# opencode
export PATH=/Users/maor/.opencode/bin:$PATH
