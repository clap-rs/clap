_bin__name() {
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
                cmd="bin__name"
                ;;
            bin__name,help)
                cmd="bin__name__subcmd__help"
                ;;
            bin__name,test)
                cmd="bin__name__subcmd__test"
                ;;
            bin__name__subcmd__help,help)
                cmd="bin__name__subcmd__help__subcmd__help"
                ;;
            bin__name__subcmd__help,test)
                cmd="bin__name__subcmd__help__subcmd__test"
                ;;
            *)
                ;;
        esac
    done

    case "${cmd}" in
        bin__name)
            opts="-c -v -h --help test help"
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
        bin__subcmd__name__subcmd__help)
            opts="test help"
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
        bin__subcmd__name__subcmd__help__subcmd__help)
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
        bin__subcmd__name__subcmd__help__subcmd__test)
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
        bin__subcmd__name__subcmd__test)
            opts="-d -c -h --help"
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
    esac
}

if [[ "${BASH_VERSINFO[0]}" -eq 4 && "${BASH_VERSINFO[1]}" -ge 4 || "${BASH_VERSINFO[0]}" -gt 4 ]]; then
    complete -F _bin__name -o nosort -o bashdefault -o default bin-name
else
    complete -F _bin__name -o bashdefault -o default bin-name
fi
