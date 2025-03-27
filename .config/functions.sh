function update_nvim()
{
    mkdir -p ~/nvim-macos-arm64
    pushd ~/nvim-macos-arm64
    rm -rf ~/nvim-macos-arm64/backup
    mkdir -p ~/nvim-macos-arm64/backup
    mv ~/nvim-macos-arm64/* ~/nvim-macos-arm64/backup
    curl -L -o nvim-macos.tar.gz https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz
    xattr -c ./nvim-macos.tar.gz
    tar xzvf nvim-macos.tar.gz -C ~
    mkdir -p ~/bin && [ ! -L ~/bin/nvim ] && [ -e ~/nvim-macos-arm64/bin/nvim ] && ln -s ~/nvim-macos-arm64/bin/nvim ~/bin/nvim && echo "Link created" || echo "Link already exists or target not found"
    popd
}

function rabbit_dev()
{
    aws sso login --sso-session Orchid

    while true; do
        fw_dev
        echo "fw_dev crashed or exited. Restarting..."
        sleep 1  # Optional: Wait before restarting
    done
}

function rabbit_stg()
{
    aws sso login --sso-session Orchid

    while true; do
        fw_stg
        echo "fw_stg crashed or exited. Restarting..."
        sleep 1  # Optional: Wait before restarting
    done
}

function aws_creds()
{
    local CREDS=$(aws configure export-credentials)

    # Extract the required fields
    local AWS_ACCESS_KEY=$(echo "$CREDS" | jq -r '.AccessKeyId')
    local AWS_SECRET_KEY=$(echo "$CREDS" | jq -r '.SecretAccessKey')
    local AWS_SESSION_TOKEN=$(echo "$CREDS" | jq -r '.SessionToken')
    local AWS_REGION=eu-central-1

    if [ -z "$AWS_ACCESS_KEY" ] || [ -z "$AWS_SECRET_KEY" ] || [ -z "$AWS_REGION" ]; then
        echo "Error: Could not retrieve AWS credentials or region"
        return 1
    fi

    # Export the BEDROCK_KEYS environment variable with session token if it exists
    if [ -n "$AWS_SESSION_TOKEN" ] && [ "$AWS_SESSION_TOKEN" != "null" ]; then
        export BEDROCK_KEYS="$AWS_ACCESS_KEY,$AWS_SECRET_KEY,$AWS_REGION,$AWS_SESSION_TOKEN"
    else
        export BEDROCK_KEYS="$AWS_ACCESS_KEY,$AWS_SECRET_KEY,$AWS_REGION"
    fi

    echo "BEDROCK_KEYS environment variable has been set"
}
function set_research()
{
	export AWS_PROFILE=orchid-research
	aws sso login --sso-session Orchid
	aws_creds
}

function set_dev()
{
	export AWS_PROFILE=orchid-development
	aws sso login --sso-session Orchid
}
