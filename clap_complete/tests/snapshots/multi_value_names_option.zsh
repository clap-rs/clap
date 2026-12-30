#compdef my-app

autoload -U is-at-least

_my-app() {
    typeset -A opt_args
    typeset -a _arguments_options
    local ret=1

    if is-at-least 5.2; then
        _arguments_options=(-s -S -C)
    else
        _arguments_options=(-s -C)
    fi

    local context curcontext="$curcontext" state line
    _arguments "${_arguments_options[@]}" : \
'*--pair=[multi-valued option with distinct value names]:KEY:_default:KEY:_default:KEY:_default' \
'--range=[open-ended multi-valued option with value names]:START:_default:START:_default:START:_default' \
'--optional=[optional value with a value name]::OPT:_default' \
'--addr=[value names with zsh special characters]:HOST:PORT:_default:HOST:PORT:_default' \
'-h[Print help]' \
'--help[Print help]' \
&& ret=0
}

(( $+functions[_my-app_commands] )) ||
_my-app_commands() {
    local commands; commands=()
    _describe -t commands 'my-app commands' commands "$@"
}

if [ "$funcstack[1]" = "_my-app" ]; then
    _my-app "$@"
else
    compdef _my-app my-app
fi
