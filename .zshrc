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
export PATH="$HOME/.dotnet/tools:$HOME/bin:$HOME/.fzf/bin:/opt/homebrew/opt/curl/bin:$PATH:/Users/maor/.local/bin"
export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=245,underline,bold"
export HISTFILE=~/.zsh_history
export HISTSIZE=100000
export SAVEHIST=100000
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
#    ZSTYLES    ##
##################
[[ -e $HOME/.zstyles ]] && source $HOME/.zstyles

##################
#    PLUGINS    ##
##################
## Zinit-based plugin loading

# --- Core helpers / completion utils ---

# Custom completions must be on fpath before ez-compinit runs
fpath+=("/Users/maor/.zsh/completions")
fpath+=("${XDG_CACHE_HOME:-$HOME/.cache}/zinit/completions")

# ez-compinit defers compinit to first prompt, replays compdef queue,
# and compiles .zcompdump in background — do not call compinit manually
zi light mattmc3/ez-compinit

# --- Oh My Zsh plugins (via OMZ:: snippets, no OMZ install needed) ---

zi snippet OMZ::plugins/sudo
zi snippet OMZ::plugins/ssh-agent

# Deferred — not needed before first prompt
zi ice wait lucid; zi snippet OMZ::plugins/docker-compose
zi ice wait lucid; zi snippet OMZ::plugins/fancy-ctrl-z

# Docker completion — generated once and cached; no OMZ snippet needed
zinit ice wait lucid atload'
  if (( $+commands[docker] )) && [[ ! -f "${XDG_CACHE_HOME:-$HOME/.cache}/zinit/completions/_docker" ]]; then
    mkdir -p "${XDG_CACHE_HOME:-$HOME/.cache}/zinit/completions"
    docker completion zsh >| "${XDG_CACHE_HOME:-$HOME/.cache}/zinit/completions/_docker"
  fi
' for zdharma-continuum/null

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

# zsh-autopair (also kind:defer)
zi ice wait lucid
zi light hlissner/zsh-autopair

# --- Final plugins (completions & helpers) ---

# Extra completions (deferred — only needed at first Tab press)
zi ice wait lucid; zi light zsh-users/zsh-completions

# Autosuggestions (you already configure ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE above)
# zi light zsh-users/zsh-autosuggestions
# Autosuggestions
zinit wait lucid atload'unset ZSH_AUTOSUGGEST_USE_ASYNC; _zsh_autosuggest_start' light-mode for \
    zsh-users/zsh-autosuggestions

# zsh-patina must load BEFORE history-substring-search so its _zsh_highlight
# shim is already defined when history-substring-search initializes. Without
# this ordering, history-substring-search registers its own competing
# zle-line-pre-redraw hooks and the two plugins conflict, causing syntax
# highlighting to not update after selecting a history entry.
zinit ice as"program" from"gh-r" pick"zsh-patina-*/zsh-patina" atload'eval "$(zsh-patina activate)"'
zinit light michel-kraemer/zsh-patina

# History substring search (matches your keybindings)
zinit light 'zsh-users/zsh-history-substring-search'

##################
#      FZF      ##
##################
# Cache fzf shell integration to avoid process substitution fork on every startup
_fzf_cache="${XDG_CACHE_HOME:-$HOME/.cache}/fzf-init.zsh"
if [[ ! -f "$_fzf_cache" ]] && (( $+commands[fzf] )); then
  fzf --zsh >| "$_fzf_cache"
fi
[[ -f "$_fzf_cache" ]] && source "$_fzf_cache"
unset _fzf_cache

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
if (( $+commands[fd] )); then
	export FZF_DEFAULT_COMMAND="fd --type file --color=always"
	export FZF_DEFAULT_OPTS="${FZF_DEFAULT_OPTS} --ansi"
elif (( $+commands[rg] )); then
	export FZF_DEFAULT_COMMAND='rg -p ~/.gitignore -g ""'
fi
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"


##################
#    TOOL INIT   ##
##################
# zoxide must be deferred with `wait` so its compdef call runs AFTER ez-compinit's
# run-compinit precmd hook has fired and the real compdef is active. If eval'd
# synchronously during .zshrc, compinit overwrites the __zoxide_z_complete
# binding for `cd` when it registers its own _cd completion.
zinit wait lucid as'null' atload'eval "$(zoxide init --cmd cd zsh)"' for zdharma-continuum/null


##################
#      P10K     ##
##################
# Load Powerlevel10k configuration
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Disable async suggestion fetching — prevents race where POSTDISPLAY is
# momentarily empty between fetch and render, causing Right Arrow / End to
# not accept the visible ghost text
# opencode
export PATH=/Users/maor/.opencode/bin:$PATH

# analyze.sh completion (scripts/remote_rerun/completions)
# Note: fpath for ~/.zsh/completions is added before ez-compinit above
