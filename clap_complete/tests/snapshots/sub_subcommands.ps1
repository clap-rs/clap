
using namespace System.Management.Automation
using namespace System.Management.Automation.Language

Register-ArgumentCompleter -Native -CommandName 'my-app' -ScriptBlock {
    param($wordToComplete, $commandAst, $cursorPosition)

    $commandElements = $commandAst.CommandElements
    $command = @(
        'my-app'
        for ($i = 1; $i -lt $commandElements.Count; $i++) {
            $element = $commandElements[$i]
            if ($element -isnot [StringConstantExpressionAst] -or
                $element.StringConstantType -ne [StringConstantType]::BareWord -or
                $element.Value.StartsWith('-') -or
                $element.Value -eq $wordToComplete) {
                break
            }
            $element.Value
        })

    $completions = @()
    for ($i = $command.Count; $i -gt 0; $i--) {
        $matched = $true
        $completions = @(switch ($command[0..($i - 1)] -join ';') {
            'my-app' {
                [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'some config file')
                [CompletionResult]::new('-C', '-C ', [CompletionResultType]::ParameterName, 'some config file')
                [CompletionResult]::new('--config', '--config', [CompletionResultType]::ParameterName, 'some config file')
                [CompletionResult]::new('--conf', '--conf', [CompletionResultType]::ParameterName, 'some config file')
                [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
                [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
                [CompletionResult]::new('-V', '-V ', [CompletionResultType]::ParameterName, 'Print version')
                [CompletionResult]::new('--version', '--version', [CompletionResultType]::ParameterName, 'Print version')
                [CompletionResult]::new('test', 'test', [CompletionResultType]::ParameterValue, 'tests things')
                [CompletionResult]::new('some_cmd', 'some_cmd', [CompletionResultType]::ParameterValue, 'top level subcommand')
                [CompletionResult]::new('some_cmd_alias', 'some_cmd_alias', [CompletionResultType]::ParameterValue, 'top level subcommand')
                [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
                break
            }
            'my-app;test' {
                [CompletionResult]::new('--case', '--case', [CompletionResultType]::ParameterName, 'the case to test')
                [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
                [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
                [CompletionResult]::new('-V', '-V ', [CompletionResultType]::ParameterName, 'Print version')
                [CompletionResult]::new('--version', '--version', [CompletionResultType]::ParameterName, 'Print version')
                break
            }
            'my-app;some_cmd' {
                [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
                [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
                [CompletionResult]::new('-V', '-V ', [CompletionResultType]::ParameterName, 'Print version')
                [CompletionResult]::new('--version', '--version', [CompletionResultType]::ParameterName, 'Print version')
                [CompletionResult]::new('sub_cmd', 'sub_cmd', [CompletionResultType]::ParameterValue, 'sub-subcommand')
                [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
                break
            }
            'my-app;some_cmd_alias' {
                [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
                [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
                [CompletionResult]::new('-V', '-V ', [CompletionResultType]::ParameterName, 'Print version')
                [CompletionResult]::new('--version', '--version', [CompletionResultType]::ParameterName, 'Print version')
                [CompletionResult]::new('sub_cmd', 'sub_cmd', [CompletionResultType]::ParameterValue, 'sub-subcommand')
                [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
                break
            }
            'my-app;some_cmd;sub_cmd' {
                [CompletionResult]::new('--config', '--config', [CompletionResultType]::ParameterName, 'the other case to test')
                [CompletionResult]::new('--flag', '--flag', [CompletionResultType]::ParameterName, 'Another arg to test')
                [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
                [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
                [CompletionResult]::new('-V', '-V ', [CompletionResultType]::ParameterName, 'Print version')
                [CompletionResult]::new('--version', '--version', [CompletionResultType]::ParameterName, 'Print version')
                break
            }
            'my-app;some_cmd_alias;sub_cmd' {
                [CompletionResult]::new('--config', '--config', [CompletionResultType]::ParameterName, 'the other case to test')
                [CompletionResult]::new('--flag', '--flag', [CompletionResultType]::ParameterName, 'Another arg to test')
                [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
                [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
                [CompletionResult]::new('-V', '-V ', [CompletionResultType]::ParameterName, 'Print version')
                [CompletionResult]::new('--version', '--version', [CompletionResultType]::ParameterName, 'Print version')
                break
            }
            'my-app;some_cmd;help' {
                [CompletionResult]::new('sub_cmd', 'sub_cmd', [CompletionResultType]::ParameterValue, 'sub-subcommand')
                [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
                break
            }
            'my-app;some_cmd;help;sub_cmd' {
                break
            }
            'my-app;some_cmd;help;help' {
                break
            }
            'my-app;some_cmd_alias;help' {
                [CompletionResult]::new('sub_cmd', 'sub_cmd', [CompletionResultType]::ParameterValue, 'sub-subcommand')
                [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
                break
            }
            'my-app;some_cmd_alias;help;sub_cmd' {
                break
            }
            'my-app;some_cmd_alias;help;help' {
                break
            }
            'my-app;help' {
                [CompletionResult]::new('test', 'test', [CompletionResultType]::ParameterValue, 'tests things')
                [CompletionResult]::new('some_cmd', 'some_cmd', [CompletionResultType]::ParameterValue, 'top level subcommand')
                [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
                break
            }
            'my-app;help;test' {
                break
            }
            'my-app;help;some_cmd' {
                [CompletionResult]::new('sub_cmd', 'sub_cmd', [CompletionResultType]::ParameterValue, 'sub-subcommand')
                break
            }
            'my-app;help;some_cmd;sub_cmd' {
                break
            }
            'my-app;help;help' {
                break
            }
            default {
                $matched = $false
            }
        })
        if ($matched) {
            break
        }
    }

    $completions.Where{ $_.CompletionText -like "$wordToComplete*" } |
        Sort-Object -Property ListItemText
}
