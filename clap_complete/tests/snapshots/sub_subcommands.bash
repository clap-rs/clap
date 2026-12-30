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
            my__app,some_cmd)
                cmd="my__app__subcmd__some_cmd"
                ;;
            my__app,some_cmd_alias)
                cmd="my__app__subcmd__some_cmd"
                ;;
            my__app,test)
                cmd="my__app__subcmd__test"
                ;;
            my__app__subcmd__help,help)
                cmd="my__app__subcmd__help__subcmd__help"
                ;;
            my__app__subcmd__help,some_cmd)
                cmd="my__app__subcmd__help__subcmd__some_cmd"
                ;;
            my__app__subcmd__help,test)
                cmd="my__app__subcmd__help__subcmd__test"
                ;;
            my__app__subcmd__help__subcmd__some_cmd,sub_cmd)
                cmd="my__app__subcmd__help__subcmd__some_cmd__subcmd__sub_cmd"
                ;;
            my__app__subcmd__some_cmd,help)
                cmd="my__app__subcmd__some_cmd__subcmd__help"
                ;;
            my__app__subcmd__some_cmd,sub_cmd)
                cmd="my__app__subcmd__some_cmd__subcmd__sub_cmd"
                ;;
            my__app__subcmd__some_cmd__subcmd__help,help)
                cmd="my__app__subcmd__some_cmd__subcmd__help__subcmd__help"
                ;;
            my__app__subcmd__some_cmd__subcmd__help,sub_cmd)
                cmd="my__app__subcmd__some_cmd__subcmd__help__subcmd__sub_cmd"
                ;;
            *)
                ;;
        esac
    done

    case "${cmd}" in
        my__app)
            opts="-C -c -h -V --conf --config --help --version first second test some_cmd some_cmd_alias help"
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
            opts="test some_cmd help"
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
        my__subcmd__app__subcmd__help__subcmd__some_cmd)
            opts="sub_cmd"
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
        my__subcmd__app__subcmd__help__subcmd__some_cmd__subcmd__sub_cmd)
            opts=""
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 4 ]] ; then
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
        my__subcmd__app__subcmd__some_cmd)
            opts="-h -V --help --version sub_cmd help"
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
        my__subcmd__app__subcmd__some_cmd__subcmd__help)
            opts="sub_cmd help"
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
        my__subcmd__app__subcmd__some_cmd__subcmd__help__subcmd__help)
            opts=""
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 4 ]] ; then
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
        my__subcmd__app__subcmd__some_cmd__subcmd__help__subcmd__sub_cmd)
            opts=""
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 4 ]] ; then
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
        my__subcmd__app__subcmd__some_cmd__subcmd__sub_cmd)
            opts="-h -V --config --flag --help --version"
            if [[ ${cur} == -* || ${COMP_CWORD} -eq 3 ]] ; then
                IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "${opts}" -- "${cur}")" || true
                return 0
            fi
            case "${prev}" in
                --config)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "Lest quotes, aren't escaped. Second to trigger display of options" -- "${cur}")" || true
                    return 0
                    ;;
                --flag)
                    IFS=$'\n' read -r -d '' -a COMPREPLY <<< "$(compgen -W "Test quotes ', without help. Second to trigger display of options" -- "${cur}")" || true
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
