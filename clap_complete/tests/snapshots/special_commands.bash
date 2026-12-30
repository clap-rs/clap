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
            my__app,help)
                cmd="my__app__subcmd__help"
                ;;
            my__app,some-cmd-with-hyphens)
                cmd="my__app__subcmd__some__subcmd__cmd__subcmd__with__subcmd__hyphens"
                ;;
            my__app,some-hidden-cmd)
                cmd="my__app__subcmd__some__subcmd__hidden__subcmd__cmd"
                ;;
            my__app,some_cmd)
                cmd="my__app__subcmd__some_cmd"
                ;;
            my__app,test)
                cmd="my__app__subcmd__test"
                ;;
            my__app__subcmd__help,help)
                cmd="my__app__subcmd__help__subcmd__help"
                ;;
            my__app__subcmd__help,some-cmd-with-hyphens)
                cmd="my__app__subcmd__help__subcmd__some__subcmd__cmd__subcmd__with__subcmd__hyphens"
                ;;
            my__app__subcmd__help,some-hidden-cmd)
                cmd="my__app__subcmd__help__subcmd__some__subcmd__hidden__subcmd__cmd"
                ;;
            my__app__subcmd__help,some_cmd)
                cmd="my__app__subcmd__help__subcmd__some_cmd"
                ;;
            my__app__subcmd__help,test)
                cmd="my__app__subcmd__help__subcmd__test"
                ;;
            *)
                ;;
        esac
    done

    case "${cmd}" in
        my__app)
            opts="-C -c -h -V --conf --config --help --version first second test some_cmd some-cmd-with-hyphens some-hidden-cmd help"
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 1 ]] ; then
                IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
                return 0
            fi
            case "${prev}" in
                *)
                    COMPREPLY=()
                    ;;
            esac
            IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
            return 0
            ;;
        my__subcmd__app__subcmd__help)
            opts="test some_cmd some-cmd-with-hyphens some-hidden-cmd help"
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 2 ]] ; then
                IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
                return 0
            fi
            case "${prev}" in
                *)
                    COMPREPLY=()
                    ;;
            esac
            IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
            return 0
            ;;
        my__subcmd__app__subcmd__help__subcmd__help)
            opts=""
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 3 ]] ; then
                IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
                return 0
            fi
            case "${prev}" in
                *)
                    COMPREPLY=()
                    ;;
            esac
            IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
            return 0
            ;;
        my__subcmd__app__subcmd__help__subcmd__some__subcmd__cmd__subcmd__with__subcmd__hyphens)
            opts=""
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 3 ]] ; then
                IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
                return 0
            fi
            case "${prev}" in
                *)
                    COMPREPLY=()
                    ;;
            esac
            IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
            return 0
            ;;
        my__subcmd__app__subcmd__help__subcmd__some__subcmd__hidden__subcmd__cmd)
            opts=""
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 3 ]] ; then
                IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
                return 0
            fi
            case "${prev}" in
                *)
                    COMPREPLY=()
                    ;;
            esac
            IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
            return 0
            ;;
        my__subcmd__app__subcmd__help__subcmd__some_cmd)
            opts=""
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 3 ]] ; then
                IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
                return 0
            fi
            case "${prev}" in
                *)
                    COMPREPLY=()
                    ;;
            esac
            IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
            return 0
            ;;
        my__subcmd__app__subcmd__help__subcmd__test)
            opts=""
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 3 ]] ; then
                IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
                return 0
            fi
            case "${prev}" in
                *)
                    COMPREPLY=()
                    ;;
            esac
            IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
            return 0
            ;;
        my__subcmd__app__subcmd__some__subcmd__cmd__subcmd__with__subcmd__hyphens)
            opts="-h -V --help --version"
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 2 ]] ; then
                IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
                return 0
            fi
            case "${prev}" in
                *)
                    COMPREPLY=()
                    ;;
            esac
            IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
            return 0
            ;;
        my__subcmd__app__subcmd__some__subcmd__hidden__subcmd__cmd)
            opts="-h -V --help --version"
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 2 ]] ; then
                IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
                return 0
            fi
            case "${prev}" in
                *)
                    COMPREPLY=()
                    ;;
            esac
            IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
            return 0
            ;;
        my__subcmd__app__subcmd__some_cmd)
            opts="-h -V --config --help --version"
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 2 ]] ; then
                IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
                return 0
            fi
            case "${prev}" in
                --config)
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
        my__subcmd__app__subcmd__test)
            opts="-h -V --case --help --version"
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 2 ]] ; then
                IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
                return 0
            fi
            case "${prev}" in
                --case)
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
