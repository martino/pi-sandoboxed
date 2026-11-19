function pii-apple
    container run --rm -it \
        -v "$PWD:/workspace" \
        -v "$HOME/.pi/agent:/root/.pi/agent" \
        -w /workspace \
        pi-sandbox $argv
end
