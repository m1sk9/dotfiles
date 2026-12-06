#!/usr/bin/env fish

# Why not repeat update / upgrade / cleanup here: brew-autoupdate.sh (the weekly
# LaunchAgent) already runs them; calling it keeps one definition and shares its lock,
# so a manual sync and the weekly run cannot overlap.
~/.local/bin/brew-autoupdate.sh
brew bundle --file ~/.Brewfile
# Why not let cleanup uninstall: packages are sometimes installed without a Brewfile entry,
# so this only lists what is outside the manifest. Without a TTY on stdin `brew bundle cleanup`
# never prompts and never removes anything. --formula/--cask/--tap keeps cargo, uv and
# App Store apps out of scope; they are managed outside Homebrew.
brew bundle cleanup --formula --cask --tap --file ~/.Brewfile </dev/null
