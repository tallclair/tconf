function __wt_branches
    set -l path ""
    for line in (git worktree list --porcelain 2>/dev/null)
        if string match -qr '^worktree ' -- $line
            set path (string replace -r '^worktree ' '' -- $line)
        else if string match -qr '^branch refs/heads/' -- $line
            set -l branch (string replace -r '^branch refs/heads/' '' -- $line)
            printf '%s\t%s\n' $branch $path
        end
    end
end

complete -c wt -f
complete -c wt -n '__fish_is_nth_token 1' -a '(__wt_branches)'
complete -c wt -n 'not __fish_is_nth_token 1' -a '(__fish_complete_subcommand --fcs-skip=2)'
