alias du='du -kh'
alias cat='bat --style=numbers --theme=OneHalfDark'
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
alias fw_dev='kubectl --cluster arn:aws:eks:eu-central-1:654654313012:cluster/dev-eu-central-1 --namespace rabbitmq port-forward rabbitmq-1 5672:5672 --request-timeout="0"'
alias temporal_dev='temporal server start-dev'
