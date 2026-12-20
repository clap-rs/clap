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
                COMPREPLY=( $(compgen -W "${opts}" -- "${cur}") )
                return 0
            fi
            case "${prev}" in
                --choice)
                    COMPREPLY=($(compgen -W "bash fish zsh" -- "${cur}"))
                    return 0
                    ;;
                --unknown)
                    COMPREPLY=()
                    local candidate
                    while IFS= read -r candidate; do
                        COMPREPLY+=("${candidate}")
                    done < <(compgen -f -- "${cur}")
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
                    COMPREPLY=()
                    local candidate
                    while IFS= read -r candidate; do
                        COMPREPLY+=("${candidate}")
                    done < <(compgen -f -- "${cur}")
                    return 0
                    ;;
                -p)
                    COMPREPLY=()
                    local candidate
                    while IFS= read -r candidate; do
                        COMPREPLY+=("${candidate}")
                    done < <(compgen -f -- "${cur}")
                    return 0
                    ;;
                --file)
                    COMPREPLY=()
                    local candidate
                    while IFS= read -r candidate; do
                        COMPREPLY+=("${candidate}")
                    done < <(compgen -f -- "${cur}")
                    if [[ "${BASH_VERSINFO[0]}" -ge 4 ]]; then
                        compopt -o filenames
                    fi
                    return 0
                    ;;
                -f)
                    COMPREPLY=()
                    local candidate
                    while IFS= read -r candidate; do
                        COMPREPLY+=("${candidate}")
                    done < <(compgen -f -- "${cur}")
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
                    COMPREPLY=()
                    local candidate
                    while IFS= read -r candidate; do
                        COMPREPLY+=("${candidate}")
                    done < <(compgen -f -- "${cur}")
                    return 0
                    ;;
                -e)
                    COMPREPLY=()
                    local candidate
                    while IFS= read -r candidate; do
                        COMPREPLY+=("${candidate}")
                    done < <(compgen -f -- "${cur}")
                    return 0
                    ;;
                --cmd-name)
                    COMPREPLY=()
                    local candidate
                    while IFS= read -r candidate; do
                        COMPREPLY+=("${candidate}")
                    done < <(compgen -f -- "${cur}")
                    return 0
                    ;;
                --cmd)
                    COMPREPLY=()
                    local candidate
                    while IFS= read -r candidate; do
                        COMPREPLY+=("${candidate}")
                    done < <(compgen -f -- "${cur}")
                    return 0
                    ;;
                -c)
                    COMPREPLY=()
                    local candidate
                    while IFS= read -r candidate; do
                        COMPREPLY+=("${candidate}")
                    done < <(compgen -f -- "${cur}")
                    return 0
                    ;;
                --user)
                    COMPREPLY=()
                    local candidate
                    while IFS= read -r candidate; do
                        COMPREPLY+=("${candidate}")
                    done < <(compgen -f -- "${cur}")
                    return 0
                    ;;
                -u)
                    COMPREPLY=()
                    local candidate
                    while IFS= read -r candidate; do
                        COMPREPLY+=("${candidate}")
                    done < <(compgen -f -- "${cur}")
                    return 0
                    ;;
                --host)
                    COMPREPLY=()
                    local candidate
                    while IFS= read -r candidate; do
                        COMPREPLY+=("${candidate}")
                    done < <(compgen -f -- "${cur}")
                    return 0
                    ;;
                -H)
                    COMPREPLY=()
                    local candidate
                    while IFS= read -r candidate; do
                        COMPREPLY+=("${candidate}")
                    done < <(compgen -f -- "${cur}")
                    return 0
                    ;;
                --url)
                    COMPREPLY=()
                    local candidate
                    while IFS= read -r candidate; do
                        COMPREPLY+=("${candidate}")
                    done < <(compgen -f -- "${cur}")
                    return 0
                    ;;
                --email)
                    COMPREPLY=()
                    local candidate
                    while IFS= read -r candidate; do
                        COMPREPLY+=("${candidate}")
                    done < <(compgen -f -- "${cur}")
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
