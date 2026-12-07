# dotfiles

dotfiles for setting up m1sk9's development environment.

Supports macOS and can be set up using [chezmoi](https://github.com/twpayne/chezmoi).

## Installation

### Before you start

1. Sign in to the App Store (the Brewfile installs App Store apps with `mas`, which cannot sign in by itself).
2. Insert the YubiKey.
3. Download the passphrase-protected age key (`.chezmoi-key.age`) from Proton Pass. It is kept out of this public repository.

### Run

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b ~/.local/bin init m1sk9
cp ~/Downloads/.chezmoi-key.age ~/dotfiles/
~/.local/bin/chezmoi apply
```

`init` clones the repository to `~/dotfiles`, and `apply` sets everything up. Along the way it asks for:

- the passphrase of the age key (`.chezmoi-key.age`)
- your password for `sudo` (Homebrew, and switching the login shell to fish)

In order, the apply:

1. decrypts the age key to `~/.config/chezmoi/key.txt`
2. installs Homebrew (with the Command Line Tools), runs `brew bundle`, and installs Claude Code
3. deploys the dotfiles and runs the setup scripts (Rust, MCP servers, herdr plugins, macOS defaults)
4. imports the GPG public key and creates the YubiKey stubs
5. switches the `~/dotfiles` remote to SSH
6. makes fish the login shell, and removes the bootstrap copy of chezmoi in favour of the Homebrew one

If the YubiKey or the App Store sign-in was missing, fix it and run `chezmoi apply` again.

### After it finishes

1. Open Hammerspoon and grant it Accessibility access.
2. Run `claude` and log in.
3. Open a new terminal (fish starts as the login shell).
4. Enter the YubiKey PIN on the first `git pull` / `git push`.

## Editing encrypted files

Some files in this repository are encrypted with [age](https://age-encryption.org/), for example `dot_config/trier/encrypted_config.toml.age`. The file in the repository is ciphertext, so do not edit it directly with a text editor or an AI agent's file-editing tool. Edit it through chezmoi, which decrypts it, opens the editor, and encrypts the result again when you save.

Prerequisites:

- The age identity `~/.config/chezmoi/key.txt` exists (`chezmoi apply` creates it from `.chezmoi-key.age`).
- Homebrew `age` 1.4 or later is installed. chezmoi's built-in age can decrypt but cannot encrypt.

Steps:

1. Find the target path of the file with `chezmoi source-path`, or use the path under `$HOME` that the file deploys to (for example `~/.config/trier/config.toml`).
2. Run `chezmoi edit ~/.config/trier/config.toml`. Add `--apply` to deploy the change right away.
3. Save and quit the editor (`hx` is configured as `[edit] command`). chezmoi writes the re-encrypted content back to the source file.
4. Check the result with `chezmoi diff`, then commit and push the `.age` file.

Notes:

- Do not leave plaintext in `$HOME` or in the repository. Do not run `chezmoi cat` or `chezmoi decrypt` redirected into a tracked file.
- To add a new encrypted file, run `chezmoi add --encrypt <path>` instead of `chezmoi add`.
- Re-encryption uses the recipients listed under `[age]` in `.chezmoi.toml.tmpl`. Keep that list in sync when you change keys.

## Special Thanks

The following content is sourced from the references listed below. Thank you, as always, for the helpful information.

All files (everyday): [Anthropic](https://www.anthropic.com) & [Claude](https://claude.ai/) ;)

- `private_dot_claude/CLAUDE.md`
  - **情報源の扱い**: Void戦士ちゃん (@voidwarriorchan) - [「日本語でAIが馬鹿にならないようにするSkill」](https://x.com/voidwarriorchan/status/2070841754815971773)

## License

These dotfiles are distributed under ["The Unlicense"](./LICENSE). Feel free to reference the config, but I take no responsibility.
