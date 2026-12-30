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
            opts="-p -f -d -e -c -u -H -h --choice --unknown --other --path --file --dir --exe --cmd-name --cmd --user --host --url --email --help"
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 1 ]] ; then
                IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
                return 0
            fi
            case "${prev}" in
                --choice)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "bash fish zsh" -- "${cur}")" || true
                    return 0
                    ;;
                --unknown)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -f "${cur}")" || true
                    return 0
                    ;;
                --other)
                    COMPREPLY=("${cur}")
                    if [[ "${BASH_VERSINFO[0]}" -ge 4 ]]; then
                        compopt -o nospace
                    fi
                    return 0
                    ;;
                --path)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -f "${cur}")" || true
                    return 0
                    ;;
                -p)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -f "${cur}")" || true
                    return 0
                    ;;
                --file)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -f "${cur}")" || true
                    if [[ "${BASH_VERSINFO[0]}" -ge 4 ]]; then
                        compopt -o filenames
                    fi
                    return 0
                    ;;
                -f)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -f "${cur}")" || true
                    if [[ "${BASH_VERSINFO[0]}" -ge 4 ]]; then
                        compopt -o filenames
                    fi
                    return 0
                    ;;
                --dir)
                    COMPREPLY=()
                    if [[ "${BASH_VERSINFO[0]}" -ge 4 ]]; then
                        compopt -o plusdirs
                    fi
                    return 0
                    ;;
                -d)
                    COMPREPLY=()
                    if [[ "${BASH_VERSINFO[0]}" -ge 4 ]]; then
                        compopt -o plusdirs
                    fi
                    return 0
                    ;;
                --exe)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -f "${cur}")" || true
                    return 0
                    ;;
                -e)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -f "${cur}")" || true
                    return 0
                    ;;
                --cmd-name)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -f "${cur}")" || true
                    return 0
                    ;;
                --cmd)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -f "${cur}")" || true
                    return 0
                    ;;
                -c)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -f "${cur}")" || true
                    return 0
                    ;;
                --user)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -f "${cur}")" || true
                    return 0
                    ;;
                -u)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -f "${cur}")" || true
                    return 0
                    ;;
                --host)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -f "${cur}")" || true
                    return 0
                    ;;
                -H)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -f "${cur}")" || true
                    return 0
                    ;;
                --url)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -f "${cur}")" || true
                    return 0
                    ;;
                --email)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -f "${cur}")" || true
                    return 0
                    ;;
                *)
                    COMPREPLY=()
                    ;;
            esac
            IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
            return 0
            ;;
    esac
}

if [[ "${BASH_VERSINFO[0]}" -eq 4 && "${BASH_VERSINFO[1]}" -ge 4 || "${BASH_VERSINFO[0]}" -gt 4 ]]; then
    complete -F _my__app -o nosort -o bashdefault -o default my-app
else
    complete -F _my__app -o bashdefault -o default my-app
fi
