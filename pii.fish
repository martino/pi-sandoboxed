function pii
    docker run --rm -it \
        -v "$PWD:/workspace" \
        -v /Users/martino.pizzol/.pi/agent:/root/.pi/agent \
        -w /workspace \
        pi-sandbox $argv
end

