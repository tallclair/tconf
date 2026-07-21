function fish_title
    # 1. Determine the prefix: shpool session takes priority over SSH hostname
    set -l prefix
    if set -q SHPOOL_SESSION_NAME
        set prefix "[$SHPOOL_SESSION_NAME]"
    else if set -q SSH_TTY
        set prefix "["(prompt_hostname | string sub -l 10 | string collect)"]"
    end

    # 2. Get the current command or override (truncated to 20 chars)
    set -l command
    if set -q argv[1]
        set command (string sub -l 20 -- $argv[1])
    else
        set -l current_cmd (status current-command)
        if test "$current_cmd" != fish
            set command (string sub -l 20 -- $current_cmd)
        end
    end

    # 3. Get the shortened directory path
    set -l pwd (prompt_pwd -d 1 -D 1)

    # 4. Construct the title: append running command in parentheses after the path
    if test -n "$command"
        echo -- $prefix $pwd "($command)"
    else
        echo -- $prefix $pwd
    end
end
