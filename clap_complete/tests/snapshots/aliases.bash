_my__app() {
    local i cur prev opts cmd
    COMPREPLY=()
    if [[ "${BASH_VERSINFO[0]}" -ge 4 ]]; then
        cur="$2"
    else
        cur="${COMP_WORDS[COMP_CWORD]}"
    fi
    prev="$3"
    cmd=""
    opts=""

    for i in "${COMP_WORDS[@]:0:COMP_CWORD}"
    do
        case "${cmd},${i}" in
            ",$1")
                cmd="my__app"
                ;;
            *)
                ;;
        esac
    done

    case "${cmd}" in
        my__app)
            opts="-F -f -O -o -h -V --flg --flag --opt --option --help --version"
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 1 ]] ; then
                COMPREPLY=( $(compgen -W "${opts}" -- "${cur}") )
                return 0
            fi
            case "${prev}" in
                --option)
                    local line out
                    COMPREPLY=()
                    out="$(compgen -f -- "${cur}")"
                    if [ -n "$out" ]; then
                        while IFS= read -r line; do
                            COMPREPLY+=("$line")
                        done <<< "$out"
                    fi
                    return 0
                    ;;
                --opt)
                    local line out
                    COMPREPLY=()
                    out="$(compgen -f -- "${cur}")"
                    if [ -n "$out" ]; then
                        while IFS= read -r line; do
                            COMPREPLY+=("$line")
                        done <<< "$out"
                    fi
                    return 0
                    ;;
                -o)
                    local line out
                    COMPREPLY=()
                    out="$(compgen -f -- "${cur}")"
                    if [ -n "$out" ]; then
                        while IFS= read -r line; do
                            COMPREPLY+=("$line")
                        done <<< "$out"
                    fi
                    return 0
                    ;;
                -O)
                    local line out
                    COMPREPLY=()
                    out="$(compgen -f -- "${cur}")"
                    if [ -n "$out" ]; then
                        while IFS= read -r line; do
                            COMPREPLY+=("$line")
                        done <<< "$out"
                    fi
                    return 0
                    ;;
                *)
                    COMPREPLY=()
                    ;;
            esac
            COMPREPLY=( $(compgen -W "${opts}" -- "${cur}") )
            return 0
            ;;
    esac
}

if [[ "${BASH_VERSINFO[0]}" -eq 4 && "${BASH_VERSINFO[1]}" -ge 4 || "${BASH_VERSINFO[0]}" -gt 4 ]]; then
    complete -F _my__app -o nosort -o bashdefault -o default my-app
else
    complete -F _my__app -o bashdefault -o default my-app
fi
