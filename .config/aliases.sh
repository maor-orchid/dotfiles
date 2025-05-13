alias du='du -kh'
alias cat='bat --style=numbers --theme=tokyonight_night'
alias df='df -kTh'
alias grep='grep --color=auto'
if ! type "eza" > /dev/null; then
	echo "eza not installed (install using cargo). resorting to plain ls"
	alias ls='ls -hF --color'
	alias ll='ls -al'
else
	alias ls='eza --icons=auto'
	alias ll='eza -al -snew --icons=auto'
fi
alias vi='nvim'
alias fw_dev='kubectl --context orchid-development --namespace rabbitmq port-forward rabbitmq-1 5672:5672 --request-timeout="0"'
alias fw_stg='kubectl --context orchid-staging-eu --namespace rabbitmq port-forward rabbitmq-1 5672:5672 --request-timeout="0"'
alias temporal_local='temporal server start-dev'
