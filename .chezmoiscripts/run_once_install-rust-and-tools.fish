#!/usr/bin/env fish

# Why not rely on PATH: scriptEnv pins PATH without ~/.cargo/bin.
fish_add_path --global --path $HOME/.cargo/bin

if not command -q rustup
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
end

# Why not s6n-jp/tap/ghr: the tap has no bottle for current macOS, so Homebrew builds it
# from source and keeps rust and llvm (~2GB) as build deps; it also links openssl@3,
# which broke ghr once it was cleaned up. `vendored` links libgit2/OpenSSL statically.
cargo install ghr --locked --features vendored
