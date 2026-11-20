function pii
    docker run --rm -it \
        -v "$PWD:/workspace" \
        -v "$HOME/.agents:/root/.agents" \
        -v "$HOME/.pi/agent:/root/.pi/agent" \
        -w /workspace \
        pi-sandbox $argv
end

