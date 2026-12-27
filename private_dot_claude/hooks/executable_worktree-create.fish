#!/opt/homebrew/bin/fish
# Why not a settings key: Claude Code has no setting for the base directory of
# --worktree / EnterWorktree worktrees. WorktreeCreate is the only override, and it
# replaces the default git logic, so .worktreeinclude is not processed.
# Layout mirrors Orca, so both tools put worktrees of one repository side by side:
# - main checkout at ~/Repositories/github.com/<owner>/<repo>:
#   ~/Repositories/github.com/<owner>/.worktrees/<repo>/<name>
#   (Orca's per-repository worktreeBasePath ../.worktrees)
# - anywhere else: ~/Repositories/orca-worktree/<repo>/<name>
#   (Orca's global Workspace Directory)

set -l input (cat | string collect)
set -l name (echo $input | jq -r .name)
set -l cwd (echo $input | jq -r .cwd)

set -l common (git -C $cwd rev-parse --path-format=absolute --git-common-dir)
or exit 1

set -l main (dirname $common)
set -l repo (basename $main)
set -l owner_dir (dirname $main)

set -l dir ~/Repositories/orca-worktree/$repo/$name
# git reports real paths, so the prefix must be resolved too before comparing.
if test (dirname $owner_dir) = (path resolve ~/Repositories/github.com)
    set dir $owner_dir/.worktrees/$repo/$name
end

if not test -e $dir
    mkdir -p (dirname $dir)
    git -C $cwd worktree add -b worktree-$name $dir HEAD >&2
    or exit 1
end

echo $dir
