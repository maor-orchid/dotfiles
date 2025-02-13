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
