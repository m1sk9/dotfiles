#!/usr/bin/env fish

# Usage: brew-sync.fish [--cleanup]
#   --cleanup  uninstall formulae / casks / taps outside the Brewfile after a y/n prompt

argparse h/help cleanup -- $argv
or exit 2
if set -q _flag_help
    echo "Usage: brew-sync.fish [--cleanup]"
    echo "  --cleanup  uninstall formulae / casks / taps outside the Brewfile after a y/n prompt"
    exit 0
end

# Why not repeat update / upgrade / cleanup here: brew-autoupdate.sh (the weekly
# LaunchAgent) already runs them; calling it keeps one definition and shares its lock,
# so a manual sync and the weekly run cannot overlap.
~/.local/bin/brew-autoupdate.sh
brew bundle --file ~/.Brewfile

# Why not uninstall by default: packages are sometimes installed without a Brewfile entry,
# so a plain run only lists what is outside the manifest. Without a TTY on stdin
# `brew bundle cleanup` never prompts and never removes anything.
# Why not --force with --cleanup: the y/n prompt shows the list before anything is removed.
# --formula/--cask/--tap keeps cargo, uv and App Store apps out of scope; they are managed
# outside Homebrew.
set -l cleanup brew bundle cleanup --formula --cask --tap --file ~/.Brewfile
if set -q _flag_cleanup
    $cleanup
else
    $cleanup </dev/null
end
