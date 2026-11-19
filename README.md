# Run Pi in a container

`Dockerfile.pi` builds the `pi-sandbox` image with Pi and the LiteLLM provider. You can use Docker (including OrbStack) or Apple `container`. Each runtime has its own image store.

## Docker / OrbStack

With OrbStack or Docker running, execute these commands in Fish from the repository directory:

```fish
./build-docker
source ./pii.fish
pii --version
```

Before running `pii`, check that the absolute path to the Pi configuration in `pii.fish` matches your account, or replace it with `$HOME/.pi/agent`.

## Apple container

You need an Apple Silicon Mac running macOS 26 or later. Install the `.pkg` from the [official releases](https://github.com/apple/container/releases/latest). If Fish cannot find `container` but `/usr/local/bin/container --version` works, run `fish_add_path /usr/local/bin`.

From the repository directory, run these commands in Fish:

```fish
container system start
./build-container
source ./pii-apple.fish
pii-apple --version
```

After restarting your Mac, run `container system start` again before using `pii-apple`. You do not need to rebuild the image.

## Daily use

Switch to your project directory and run `pii` or `pii-apple`. To make a function available in new Fish sessions, copy its `.fish` file to `~/.config/fish/functions/`.

The current directory is mounted at `/workspace`, and the Pi configuration directory at `/root/.pi/agent`. Both mounts are writable. The container is removed when you exit, but changes to mounted files remain on your Mac. To test Apple `container` without changing your usual Pi configuration, create `~/.pi/agent-apple` and use it as the source of the second mount in `pii-apple.fish`.
