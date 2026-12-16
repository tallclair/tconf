function wt --description "Run a command in, or cd to, a git worktree by branch name"
    if test (count $argv) -lt 1
        echo "Usage: wt <branch> [command...]" >&2
        return 1
    end

    if not git rev-parse --git-dir >/dev/null 2>&1
        echo "wt: current directory is outside a git repository" >&2
        return 1
    end

    set -l branch $argv[1]
    set -l current_path ""
    set -l target_path ""

    for line in (git worktree list --porcelain 2>/dev/null)
        if string match -qr '^worktree ' -- $line
            set current_path (string replace -r '^worktree ' '' -- $line)
        else if test "$line" = "branch refs/heads/$branch"
            set target_path $current_path
            break
        end
    end

    if test -z "$target_path"
        echo "wt: no worktree found for branch '$branch'" >&2
        return 1
    end

    if test (count $argv) -eq 1
        cd -- $target_path
    else
        fish -c 'cd -- $argv[1]; and $argv[2..]' -- $target_path $argv[2..]
    end
end
