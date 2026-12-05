#!/usr/bin/env fish

# Why not repeat update / upgrade / cleanup here: brew-autoupdate.sh (the weekly
# LaunchAgent) already runs them; calling it keeps one definition and shares its lock,
# so a manual sync and the weekly run cannot overlap.
~/.local/bin/brew-autoupdate.sh
brew bundle --file ~/.Brewfile
brew bundle cleanup --file ~/.Brewfile
