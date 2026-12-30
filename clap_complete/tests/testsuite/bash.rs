#[allow(unused_imports)]
use snapbox::assert_data_eq;

use crate::common;

#[cfg(unix)]
#[cfg(feature = "unstable-shell-tests")]
const CMD: &str = "bash";
#[cfg(unix)]
#[cfg(feature = "unstable-shell-tests")]
type RuntimeBuilder = completest_pty::BashRuntimeBuilder;

#[test]
fn basic() {
    let name = "my-app";
    let cmd = common::basic_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/basic.bash"],
        clap_complete::shells::Bash,
        cmd,
        name,
    );
}

#[test]
fn feature_sample() {
    let name = "my-app";
    let cmd = common::feature_sample_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/feature_sample.bash"],
        clap_complete::shells::Bash,
        cmd,
        name,
    );
}

#[test]
fn special_commands() {
    let name = "my-app";
    let cmd = common::special_commands_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/special_commands.bash"],
        clap_complete::shells::Bash,
        cmd,
        name,
    );
}

#[test]
fn quoting() {
    let name = "my-app";
    let cmd = common::quoting_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/quoting.bash"],
        clap_complete::shells::Bash,
        cmd,
        name,
    );
}

#[test]
fn aliases() {
    let name = "my-app";
    let cmd = common::aliases_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/aliases.bash"],
        clap_complete::shells::Bash,
        cmd,
        name,
    );
}

#[test]
fn sub_subcommands() {
    let name = "my-app";
    let cmd = common::sub_subcommands_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/sub_subcommands.bash"],
        clap_complete::shells::Bash,
        cmd,
        name,
    );
}

#[test]
fn external_subcommands() {
    let name = "my-app";
    let cmd = common::external_subcommand(name);
    common::assert_matches(
        snapbox::file!["../snapshots/external_subcommands.bash"],
        clap_complete::shells::Bash,
        cmd,
        name,
    );
}

#[test]
fn custom_bin_name() {
    let name = "my-app";
    let bin_name = "bin-name";
    let cmd = common::basic_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/custom_bin_name.bash"],
        clap_complete::shells::Bash,
        cmd,
        bin_name,
    );
}

#[test]
fn value_hint() {
    let name = "my-app";
    let cmd = common::value_hint_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/value_hint.bash"],
        clap_complete::shells::Bash,
        cmd,
        name,
    );
}

#[test]
fn value_terminator() {
    let name = "my-app";
    let cmd = common::value_terminator_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/value_terminator.bash"],
        clap_complete::shells::Bash,
        cmd,
        name,
    );
}

#[test]
fn multi_value_option() {
    let name = "my-app";
    let cmd = common::multi_value_option_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/multi_value_option.bash"],
        clap_complete::shells::Bash,
        cmd,
        name,
    );
}

#[test]
fn optional_value_option() {
    let name = "my-app";
    let cmd = common::optional_value_option_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/optional_value_option.bash"],
        clap_complete::shells::Bash,
        cmd,
        name,
    );
}

#[test]
fn optional_multi_value_option() {
    let name = "my-app";
    let cmd = common::optional_multi_value_option_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/optional_multi_value_option.bash"],
        clap_complete::shells::Bash,
        cmd,
        name,
    );
}

#[test]
fn two_multi_valued_arguments() {
    let name = "my-app";
    let cmd = common::two_multi_valued_arguments_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/two_multi_valued_arguments.bash"],
        clap_complete::shells::Bash,
        cmd,
        name,
    );
}

#[test]
fn subcommand_last() {
    let name = "my-app";
    let cmd = common::subcommand_last(name);
    common::assert_matches(
        snapbox::file!["../snapshots/subcommand_last.bash"],
        clap_complete::shells::Bash,
        cmd,
        name,
    );
}

#[test]
#[cfg(unix)]
fn sources_under_posix_mode_bash() {
    let name = "my-app";
    let mut cmd = common::value_hint_command(name);

    let mut script = vec![];
    clap_complete::generate(clap_complete::shells::Bash, &mut cmd, name, &mut script);

    let testdir = snapbox::dir::DirRoot::mutable_temp().unwrap();
    let script_path = testdir.path().unwrap().join("my-app.bash");
    std::fs::write(&script_path, script).unwrap();

    let Some(complaint) = source_under_posix_mode(&script_path) else {
        return;
    };

    assert_data_eq!(
        complaint,
        snapbox::str![""]
    );
}

/// Source `script` in POSIX-mode bash and report what it complained about.
///
/// The file name and line number are stripped so the snapshot is about the
/// complaint rather than the temp directory. Returns `None` when bash is not
/// installed, matching how the other tests here skip rather than fail.
#[cfg(unix)]
fn source_under_posix_mode(script: &std::path::Path) -> Option<String> {
    let probe = std::process::Command::new("bash")
        .arg("--version")
        .output()
        .ok()?;
    if !probe.status.success() {
        return None;
    }

    let output = std::process::Command::new("bash")
        .arg("--posix")
        .arg("-c")
        .arg(r#"source "$1""#)
        .arg("bash")
        .arg(script)
        .output()
        .unwrap();

    let stderr = String::from_utf8_lossy(&output.stderr);
    let complaint = stderr
        .rsplit_once("line ")
        .and_then(|(_, rest)| rest.split_once(": "))
        .map(|(_, message)| message)
        .unwrap_or(&stderr);
    Some(complaint.trim_end().to_owned())
}

#[test]
#[cfg(unix)]
fn path_candidates_are_not_glob_expanded() {
    use std::fs::File;

    let name = "my-app";
    let mut cmd = common::value_hint_command(name);

    let mut script = vec![];
    clap_complete::generate(clap_complete::shells::Bash, &mut cmd, name, &mut script);

    let testdir = snapbox::dir::DirRoot::mutable_temp().unwrap();
    let testdir_path = testdir.path().unwrap();
    let script_path = testdir_path.join("my-app.bash");
    std::fs::write(&script_path, script).unwrap();

    // `Job [A]` is also a glob that matches `Job A`.
    std::fs::create_dir_all(testdir_path.join("Job [A]")).unwrap();
    std::fs::create_dir_all(testdir_path.join("Job A")).unwrap();
    File::create(testdir_path.join("Job [A]/library.json")).unwrap();
    File::create(testdir_path.join("Job A/library.json")).unwrap();

    let mut actual = String::new();
    for mode in [None, Some("--posix")] {
        for setup in ["", "set -f", "shopt -s nullglob"] {
            for flag in ["--file", "-f", "--path", "-p", "--unknown", "--exe"] {
                let Some(output) = run_completion(
                    &script_path,
                    testdir_path,
                    mode,
                    setup,
                    &[name, flag, "Job [A]/l"],
                ) else {
                    return;
                };
                actual.push_str(&format!(
                    "{mode:?} {setup:?} {flag}: {}\n",
                    output.trim_end()
                ));
            }
        }
    }

    assert_data_eq!(
        actual,
        snapbox::str![[r#"
None "" --file: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
None "" -f: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
None "" --path: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
None "" -p: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
None "" --unknown: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
None "" --exe: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
None "set -f" --file: 1 [Job [A]/library.json] noglob=on ifs=$' /t/n'
None "set -f" -f: 1 [Job [A]/library.json] noglob=on ifs=$' /t/n'
None "set -f" --path: 1 [Job [A]/library.json] noglob=on ifs=$' /t/n'
None "set -f" -p: 1 [Job [A]/library.json] noglob=on ifs=$' /t/n'
None "set -f" --unknown: 1 [Job [A]/library.json] noglob=on ifs=$' /t/n'
None "set -f" --exe: 1 [Job [A]/library.json] noglob=on ifs=$' /t/n'
None "shopt -s nullglob" --file: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
None "shopt -s nullglob" -f: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
None "shopt -s nullglob" --path: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
None "shopt -s nullglob" -p: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
None "shopt -s nullglob" --unknown: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
None "shopt -s nullglob" --exe: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
Some("--posix") "" --file: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
Some("--posix") "" -f: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
Some("--posix") "" --path: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
Some("--posix") "" -p: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
Some("--posix") "" --unknown: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
Some("--posix") "" --exe: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
Some("--posix") "set -f" --file: 1 [Job [A]/library.json] noglob=on ifs=$' /t/n'
Some("--posix") "set -f" -f: 1 [Job [A]/library.json] noglob=on ifs=$' /t/n'
Some("--posix") "set -f" --path: 1 [Job [A]/library.json] noglob=on ifs=$' /t/n'
Some("--posix") "set -f" -p: 1 [Job [A]/library.json] noglob=on ifs=$' /t/n'
Some("--posix") "set -f" --unknown: 1 [Job [A]/library.json] noglob=on ifs=$' /t/n'
Some("--posix") "set -f" --exe: 1 [Job [A]/library.json] noglob=on ifs=$' /t/n'
Some("--posix") "shopt -s nullglob" --file: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
Some("--posix") "shopt -s nullglob" -f: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
Some("--posix") "shopt -s nullglob" --path: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
Some("--posix") "shopt -s nullglob" -p: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
Some("--posix") "shopt -s nullglob" --unknown: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'
Some("--posix") "shopt -s nullglob" --exe: 1 [Job [A]/library.json] noglob=off ifs=$' /t/n'

"#]]
    );

    // No candidates leaves `COMPREPLY` empty rather than holding an empty string
    let actual = run_completion(
        &script_path,
        testdir_path,
        None,
        "",
        &[name, "--path", "nomatch"],
    )
    .unwrap();
    assert_data_eq!(actual.trim_end(), snapbox::str!["0 [] noglob=off ifs=$' /t/n'"]);
}

/// Call the completion function from `script` directly for `words` (the last
/// one is the word being completed) and report the resulting `COMPREPLY`
/// along with the caller's noglob and `IFS` state afterwards.
///
/// Returns `None` when bash is not installed.
#[cfg(unix)]
fn run_completion(
    script: &std::path::Path,
    cwd: &std::path::Path,
    mode: Option<&str>,
    setup: &str,
    words: &[&str],
) -> Option<String> {
    let probe = std::process::Command::new("bash")
        .arg("--version")
        .output()
        .ok()?;
    if !probe.status.success() {
        return None;
    }

    let body = format!(
        r#"
source "$1"
shift
{setup}
COMP_WORDS=("$@")
COMP_CWORD=$(( $# - 1 ))
_my__app "$1" "${{COMP_WORDS[COMP_CWORD]}}" "${{COMP_WORDS[COMP_CWORD-1]}}" 2>/dev/null
printf '%s ' "${{#COMPREPLY[@]}}"
printf '[%s]' "${{COMPREPLY[@]}}"
case "$-" in *f*) printf ' noglob=on' ;; *) printf ' noglob=off' ;; esac
printf ' ifs=%q\n' "$IFS"
"#
    );
    let mut command = std::process::Command::new("bash");
    if let Some(mode) = mode {
        command.arg(mode);
    }
    let output = command
        .current_dir(cwd)
        .arg("-c")
        .arg(body)
        .arg("bash")
        .arg(script)
        .args(words)
        .output()
        .unwrap();
    assert!(
        output.stderr.is_empty(),
        "{}",
        String::from_utf8_lossy(&output.stderr)
    );
    Some(String::from_utf8_lossy(&output.stdout).into_owned())
}

#[test]
#[cfg(unix)]
#[cfg(feature = "unstable-shell-tests")]
fn register_completion() {
    common::register_example::<RuntimeBuilder>("static", "exhaustive");
}

#[test]
#[cfg(unix)]
#[cfg(feature = "unstable-shell-tests")]
fn complete() {
    if !common::has_command(CMD) {
        return;
    }

    let term = completest::Term::new();
    let mut runtime = common::load_runtime::<RuntimeBuilder>("static", "exhaustive");

    let input = "exhaustive \t\t";
    let expected = snapbox::str![[r#"
% 
-h              --empty-choice  empty           action          value           last            hint
--generate      --help          global          quote           pacman          alias           help
"#]];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);

    let input = "exhaustive empty \t";
    let expected = snapbox::str!["[..]% exhaustive empty "];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);

    let input = "exhaustive --empty=\t";
    let expected = snapbox::str!["[..]% exhaustive --empty="];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);

    // Issue 5239 (https://github.com/clap-rs/clap/issues/5239)
    let input = "exhaustive hint --file test\t";
    let expected = snapbox::str!["[..]% exhaustive hint --file tests/"];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);

    let input = "exhaustive quote --choice 'b\t";
    let expected = snapbox::str!["[..]% exhaustive quote --choice 'bash' "];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);

    // Type in "bx", press left arrow, then trigger completion
    let input = "exhaustive quote --choice bx\x1b[D\t";
    let expected = snapbox::str!["[..]% exhaustive quote --choice bashx"];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);

    // Trigger completion from empty space
    let input = "exhaustive quote --choice  b\x1b[D\x1b[D\t\t";
    let expected = snapbox::str![[r#"
% 
another  shell    bash     fish     zsh      
"#]];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);

    // Trigger completion immediately after "--"
    let input = "exhaustive -- hint\x1b[D\x1b[D\x1b[D\x1b[D\x1b[D\t\t";
    let expected = snapbox::str![[r#"
% 
--generate      --empty-choice  --help          
"#]];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);

    {
        use std::fs::File;
        use std::path::Path;

        let testdir = snapbox::dir::DirRoot::mutable_temp().unwrap();
        let testdir_path = testdir.path().unwrap();

        File::create(Path::new(testdir_path).join("a_file")).unwrap();
        File::create(Path::new(testdir_path).join("b_file")).unwrap();
        std::fs::create_dir_all(Path::new(testdir_path).join("c_dir")).unwrap();
        std::fs::create_dir_all(Path::new(testdir_path).join("d_dir")).unwrap();

        let input = format!(
            "exhaustive hint --file {}/\t\t",
            testdir_path.to_string_lossy()
        );
        let actual = runtime.complete(input.as_str(), &term).unwrap();
        assert!(
            actual.contains("a_file")
                && actual.contains("b_file")
                && actual.contains("c_dir")
                && actual.contains("d_dir"),
            "Actual output:\n{actual}"
        );

        let input = format!(
            "exhaustive hint --dir {}/\t\t",
            testdir_path.to_string_lossy()
        );
        let actual = runtime.complete(input.as_str(), &term).unwrap();
        assert!(
            !actual.contains("a_file")
                && !actual.contains("b_file")
                && actual.contains("c_dir")
                && actual.contains("d_dir"),
            "Actual output:\n{actual}"
        );
    }

    {
        use std::fs::File;
        use std::path::Path;

        let testdir = snapbox::dir::DirRoot::mutable_temp().unwrap();
        let testdir_path = testdir.path().unwrap();

        File::create(Path::new(testdir_path).join("foo bar.txt")).unwrap();
        File::create(Path::new(testdir_path).join("baz\tqux.txt")).unwrap();

        let input = format!(
            "exhaustive hint --file {}/b\t",
            testdir_path.to_string_lossy()
        );
        let actual = runtime.complete(input.as_str(), &term).unwrap();
        assert!(!actual.contains("foo"), "Actual output:\n{actual}");
    }

    // Glob characters in a candidate path must not be pathname-expanded
    {
        use std::fs::File;
        use std::path::Path;

        let testdir = snapbox::dir::DirRoot::mutable_temp().unwrap();
        let testdir_path = testdir.path().unwrap();

        std::fs::create_dir_all(Path::new(testdir_path).join("Job [A]")).unwrap();
        std::fs::create_dir_all(Path::new(testdir_path).join("Job A")).unwrap();
        File::create(Path::new(testdir_path).join("Job [A]/library.json")).unwrap();
        File::create(Path::new(testdir_path).join("Job A/library.json")).unwrap();

        // `--file` is `FilePath`, `--path` is `AnyPath` (the `PathBuf` default)
        // and `-p` exercises the short arm.
        for (flag, expected) in [
            ("--file", r"Job\ \[A\]/library.json"),
            ("--path", r"Job [A]/library.json"),
            ("-p", r"Job [A]/library.json"),
        ] {
            let input = format!(
                "exhaustive hint {flag} {}/Job\\ \\[A\\]/l\t",
                testdir_path.to_string_lossy()
            );
            let actual = runtime.complete(input.as_str(), &term).unwrap();
            assert!(
                actual.contains(expected) && !actual.contains("Job A"),
                "flag: {flag}\nActual output:\n{actual}"
            );
        }
    }

    let input = "exhaustive hint --other \t";
    let expected = snapbox::str!["exhaustive hint --other         % exhaustive hint --other "];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);
}

#[test]
#[cfg(all(unix, feature = "unstable-dynamic"))]
#[cfg(feature = "unstable-shell-tests")]
fn register_dynamic_env() {
    common::register_example::<RuntimeBuilder>("dynamic-env", "exhaustive");
}

#[test]
#[cfg(all(unix, feature = "unstable-dynamic"))]
#[cfg(feature = "unstable-shell-tests")]
fn complete_dynamic_env_toplevel() {
    if !common::has_command(CMD) {
        return;
    }

    let term = completest::Term::new();
    let mut runtime = common::load_runtime::<RuntimeBuilder>("dynamic-env", "exhaustive");

    let input = "exhaustive \t\t";
    let expected = snapbox::str![[r#"
% 
empty           action          value           last            hint            --generate      --help
global          quote           pacman          alias           help            --empty-choice  
"#]];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);
}

#[test]
#[cfg(all(unix, feature = "unstable-dynamic"))]
#[cfg(feature = "unstable-shell-tests")]
fn complete_dynamic_env_quoted_help() {
    if !common::has_command(CMD) {
        return;
    }

    let term = completest::Term::new();
    let mut runtime = common::load_runtime::<RuntimeBuilder>("dynamic-env", "exhaustive");

    let input = "exhaustive quote \t\t";
    let expected = snapbox::str![[r#"
% 
cmd-single-quotes  cmd-backslash      escape-help        --double-quotes    --brackets         --help
cmd-double-quotes  cmd-brackets       help               --backticks        --expansions       
cmd-backticks      cmd-expansions     --single-quotes    --backslash        --choice           
"#]];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);
}

#[test]
#[cfg(all(unix, feature = "unstable-dynamic"))]
#[cfg(feature = "unstable-shell-tests")]
fn complete_dynamic_env_option_value() {
    if !common::has_command(CMD) {
        return;
    }

    let term = completest::Term::new();
    let mut runtime = common::load_runtime::<RuntimeBuilder>("dynamic-env", "exhaustive");

    let input = "exhaustive action --choice=\t\t";
    let expected = snapbox::str![
        r#"
% 
first   second  
"#
    ];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);

    let input = "exhaustive action --choice=f\t";
    let expected = snapbox::str!["exhaustive action --choice=f    % exhaustive action --choice=f"];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);
}

#[test]
#[cfg(all(unix, feature = "unstable-dynamic"))]
#[cfg(feature = "unstable-shell-tests")]
fn complete_dynamic_env_quoted_value() {
    if !common::has_command(CMD) {
        return;
    }

    let term = completest::Term::new();
    let mut runtime = common::load_runtime::<RuntimeBuilder>("dynamic-env", "exhaustive");

    let input = "exhaustive quote --choice \t\t";
    let expected = snapbox::str![[r#"
% 
another shell  bash           fish           zsh            
"#]];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);

    let input = "exhaustive quote --choice an\t";
    let expected =
        snapbox::str!["exhaustive quote --choice an    % exhaustive quote --choice another shell "];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);
}

#[test]
#[cfg(all(unix, feature = "unstable-dynamic"))]
#[cfg(feature = "unstable-shell-tests")]
fn complete_dynamic_empty_subcommand() {
    if !common::has_command(CMD) {
        return;
    }

    let term = completest::Term::new();
    let mut runtime = common::load_runtime::<RuntimeBuilder>("dynamic-env", "exhaustive");

    let input = "exhaustive empty \t";
    let expected = snapbox::str!["exhaustive empty[..]"];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);
}

#[test]
#[cfg(all(unix, feature = "unstable-dynamic"))]
#[cfg(feature = "unstable-shell-tests")]
fn complete_dynamic_empty_option_value() {
    if !common::has_command(CMD) {
        return;
    }

    let term = completest::Term::new();
    let mut runtime = common::load_runtime::<RuntimeBuilder>("dynamic-env", "exhaustive");

    let input = "exhaustive --empty=\t";
    let expected = snapbox::str!["exhaustive --empty=[..]"];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);
}

#[test]
#[cfg(all(unix, feature = "unstable-dynamic"))]
#[cfg(feature = "unstable-shell-tests")]
fn complete_dynamic_quoted_word() {
    if !common::has_command(CMD) {
        return;
    }

    let term = completest::Term::new();
    let mut runtime = common::load_runtime::<RuntimeBuilder>("dynamic-env", "exhaustive");

    let input = "exhaustive quote --choice 'b\t";
    let expected =
        snapbox::str!["exhaustive quote --choice 'b    % exhaustive quote --choice 'bash' "];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);
}

#[test]
#[cfg(all(unix, feature = "unstable-dynamic"))]
#[cfg(feature = "unstable-shell-tests")]
fn complete_dynamic_middle_of_word() {
    if !common::has_command(CMD) {
        return;
    }

    let term = completest::Term::new();
    let mut runtime = common::load_runtime::<RuntimeBuilder>("dynamic-env", "exhaustive");

    // Type in "bx", press left arrow, then trigger completion
    let input = "exhaustive quote --choice bx\x1b[D\t";
    let expected =
        snapbox::str!["exhaustive quote --choice bx^[[D        % exhaustive quote --choice bashx"];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);

    // Trigger completion from empty space
    let input = "exhaustive quote --choice  b\x1b[D\x1b[D\t\t";
    let expected = snapbox::str![[r#"
% 
another shell  bash           fish           zsh            
"#]];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);

    // Trigger completion immediately after "--"
    let input = "exhaustive -- hint\x1b[D\x1b[D\x1b[D\x1b[D\x1b[D\t\t";
    let expected = snapbox::str![[r#"
% 
--generate      --empty-choice  --help          
"#]];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);
}

#[test]
#[cfg(all(unix, feature = "unstable-dynamic"))]
#[cfg(feature = "unstable-shell-tests")]
fn complete_dynamic_dir_no_trailing_space() {
    if !common::has_command(CMD) {
        return;
    }

    let term = completest::Term::new();
    let mut runtime = common::load_runtime::<RuntimeBuilder>("dynamic-env", "exhaustive");

    let input = "exhaustive hint --file test\t";
    let expected = snapbox::str!["exhaustive hint --file test[..]"];
    let actual = runtime.complete(input, &term).unwrap();
    assert_data_eq!(actual, expected);
}

#[test]
#[cfg(all(unix, feature = "unstable-dynamic"))]
#[cfg(feature = "unstable-shell-tests")]
fn complete_dynamic_path_not_glob_expanded() {
    use std::fs::File;

    if !common::has_command(CMD) {
        return;
    }

    let testdir = snapbox::dir::DirRoot::mutable_temp().unwrap();
    let testdir_path = testdir.path().unwrap();

    // `Job [A]` is also a glob that matches `Job A`.
    std::fs::create_dir_all(testdir_path.join("Job [A]")).unwrap();
    std::fs::create_dir_all(testdir_path.join("Job A")).unwrap();
    File::create(testdir_path.join("Job [A]/library.json")).unwrap();
    File::create(testdir_path.join("Job A/library.json")).unwrap();

    let term = completest::Term::new();
    let mut runtime = common::load_runtime::<RuntimeBuilder>("dynamic-env", "exhaustive");

    let input = format!(
        "exhaustive hint --file '{}/Job [A]/l\t",
        testdir_path.to_string_lossy()
    );
    let actual = runtime.complete(input.as_str(), &term).unwrap();
    assert!(
        actual.contains("Job [A]/library.json") && !actual.contains("Job A"),
        "Actual output:\n{actual}"
    );
}
