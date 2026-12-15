_ssh() 
{
    local cur prev opts
    COMPREPLY=()
    cur="${COMP_WORDS[COMP_CWORD]}"
    prev="${COMP_WORDS[COMP_CWORD-1]}"
    opts=$(
        shopt -s nullglob
        awk 'tolower($1) == "host" {
            for (i = 2; i <= NF && $i !~ /^#/; i++)
                if ($i !~ /[?*]/ && $i !~ /^!/) print $i
        }' "$HOME/.ssh/config" "$HOME"/.ssh/config.d/*
    )

    COMPREPLY=( $(compgen -W "$opts" -- "$cur") )
    return 0
}
complete -F _ssh ssh
