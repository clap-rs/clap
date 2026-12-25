use crate::common;

#[test]
fn basic() {
    let name = "my-app";
    let cmd = common::basic_command(name);
    common::assert_matches(snapbox::file!["../snapshots/basic.bash.roff"], cmd);
}

#[test]
fn feature_sample() {
    let name = "my-app";
    let cmd = common::feature_sample_command(name);
    common::assert_matches(snapbox::file!["../snapshots/feature_sample.bash.roff"], cmd);
}

#[test]
fn special_commands() {
    let name = "my-app";
    let cmd = common::special_commands_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/special_commands.bash.roff"],
        cmd,
    );
}

#[test]
fn quoting() {
    let name = "my-app";
    let cmd = common::quoting_command(name);
    common::assert_matches(snapbox::file!["../snapshots/quoting.bash.roff"], cmd);
}

#[test]
fn aliases() {
    let name = "my-app";
    let cmd = common::aliases_command(name);
    common::assert_matches(snapbox::file!["../snapshots/aliases.bash.roff"], cmd);
}

#[test]
fn sub_subcommands() {
    let name = "my-app";
    let cmd = common::sub_subcommands_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/sub_subcommands.bash.roff"],
        cmd,
    );
}

#[test]
fn value_hint() {
    let name = "my-app";
    let cmd = common::value_hint_command(name);
    common::assert_matches(snapbox::file!["../snapshots/value_hint.bash.roff"], cmd);
}

#[test]
fn hidden_options() {
    let name = "my-app";
    let cmd = common::hidden_option_command(name);
    common::assert_matches(snapbox::file!["../snapshots/hidden_option.bash.roff"], cmd);
}

#[test]
fn hidden_positionals() {
    let name = "my-app";
    let cmd = common::hidden_positional_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/hidden_positional.bash.roff"],
        cmd,
    );
}

#[test]
fn override_usage() {
    let name = "my-app";
    let cmd = common::override_usage_command(name);
    common::assert_matches(snapbox::file!["../snapshots/override_usage.bash.roff"], cmd);
}

#[test]
fn override_usage_single_form() {
    let name = "my-app";
    let cmd = common::override_usage_single_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/override_usage_single.bash.roff"],
        cmd,
    );
}

#[test]
#[cfg(feature = "env")]
fn value_env() {
    let name = "my-app";
    let cmd = common::env_value_command(name);
    common::assert_matches(snapbox::file!["../snapshots/value_env.bash.roff"], cmd);
}

#[test]
fn possible_values() {
    let name = "my-app";
    let cmd = common::possible_values_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/possible_values.bash.roff"],
        cmd,
    );
}

#[test]
fn sub_subcommands_help() {
    let name = "my-app";
    let mut cmd = common::sub_subcommands_command(name);
    cmd.build();
    let cmd = cmd
        .get_subcommands()
        .find(|cmd| cmd.get_display_name() == Some("my-app-help"));
    assert!(cmd.is_some(), "help subcommand not found in command");
    if let Some(cmd) = cmd {
        common::assert_matches(
            snapbox::file!["../snapshots/sub_subcommand_help.roff"],
            cmd.clone(),
        );
    }
}

#[test]
fn help_headings() {
    let name = "my-app";
    let cmd = common::help_headings(name);
    common::assert_matches(snapbox::file!["../snapshots/help_headings.bash.roff"], cmd);
}

#[test]
fn value_name_without_arg() {
    let name = "my-app";
    let cmd = common::value_name_without_arg(name);
    common::assert_matches(
        snapbox::file!["../snapshots/value_name_without_arg.bash.roff"],
        cmd,
    );
}

#[test]
fn value_with_required_equals() {
    let name = "my-app";
    let cmd = common::value_with_required_equals(name);
    common::assert_matches(
        snapbox::file!["../snapshots/value_with_required_equals.bash.roff"],
        cmd,
    );
}

#[test]
fn optional_value_with_required_equals() {
    let name = "my-app";
    let cmd = common::optional_value_with_required_equals(name);
    common::assert_matches(
        snapbox::file!["../snapshots/optional_with_required_equals_value.bash.roff"],
        cmd,
    );
}

#[test]
fn optional_value() {
    let name = "my-app";
    let cmd = common::optional_value(name);
    common::assert_matches(snapbox::file!["../snapshots/optional_value.bash.roff"], cmd);
}

#[test]
fn multiple_optional_values() {
    let name = "my-app";
    let cmd = common::multiple_optional_values(name);
    common::assert_matches(
        snapbox::file!["../snapshots/multiple_optional_values.bash.roff"],
        cmd,
    );
}

#[test]
fn variadic_values() {
    let name = "my-app";
    let cmd = common::variadic_values(name);
    common::assert_matches(
        snapbox::file!["../snapshots/variadic_values.bash.roff"],
        cmd,
    );
}

#[test]
fn configured_display_order_args() {
    let name = "my-app";
    let cmd = common::configured_display_order_args(name);
    common::assert_matches(
        snapbox::file!["../snapshots/configured_display_order_args.roff"],
        cmd,
    );
}

#[test]
fn configured_subcmd_order() {
    let name = "my-app";
    let cmd = common::configured_subcmd_order(name);
    common::assert_matches(
        snapbox::file!["../snapshots/configured_subcmd_order.roff"],
        cmd,
    );
}

#[test]
fn default_subcmd_order() {
    let name = "my-app";
    let cmd = common::default_subcmd_order(name);
    common::assert_matches(
        snapbox::file!["../snapshots/default_subcmd_order.roff"],
        cmd,
    );
}

#[test]
fn required_group() {
    let name = "my-app";
    let cmd = common::required_group_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/required_group.roff"],
        cmd,
    );
}

#[test]
fn required_group_with_required_option() {
    let name = "my-app";
    let cmd = common::required_group_with_required_option_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/required_group_with_required_option.roff"],
        cmd,
    );
}

#[test]
fn single_required_group() {
    let name = "my-app";
    let cmd = common::single_required_group_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/single_required_group.roff"],
        cmd,
    );
}

#[test]
fn optional_group() {
    let name = "my-app";
    let cmd = common::optional_group_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/optional_group.roff"],
        cmd,
    );
}

#[test]
fn count_required_group() {
    let name = "my-app";
    let cmd = common::count_required_group_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/count_required_group.roff"],
        cmd,
    );
}

#[test]
fn boolean_required_group() {
    let name = "my-app";
    let cmd = common::boolean_required_group_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/boolean_required_group.roff"],
        cmd,
    );
}

#[test]
fn positional_required_group() {
    let name = "my-app";
    let cmd = common::positional_required_group_command(name);
    common::assert_matches(
        snapbox::file!["../snapshots/positional_required_group.roff"],
        cmd,
    );
}

#[test]
fn argument_help_line_breaks() {
    let cmd = clap::Command::new("demo")
        .arg(
            clap::Arg::new("mode")
                .long("mode")
                .help_heading("Output settings")
                .long_help("Choose a mode:\ncompact\n\n.detailed"),
        )
        .arg(clap::Arg::new("input").help("Read input:\nfile\nstdin"));

    let mut default = Vec::new();
    clap_mangen::Man::new(cmd.clone())
        .render_options_section(&mut default)
        .unwrap();
    let default = String::from_utf8(default).unwrap();
    assert!(!default.contains(".br\n"));
    assert!(default.contains("Choose a mode:\ncompact\n\n\\&.detailed"));
    assert!(default.contains("Read input:\nfile\nstdin"));

    let mut preserved = Vec::new();
    clap_mangen::Man::new(cmd)
        .keep_line_breaks(true)
        .render_options_section(&mut preserved)
        .unwrap();
    let preserved = String::from_utf8(preserved).unwrap();
    let (_, output_settings) = preserved.split_once(".SH \"OUTPUT SETTINGS\"\n").unwrap();
    assert!(output_settings.contains("Choose a mode:\n.br\ncompact\n.sp\n.br\n\\&.detailed"));
    assert!(preserved.contains("Read input:\n.br\nfile\n.br\nstdin"));
}
