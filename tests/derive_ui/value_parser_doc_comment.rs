use clap::{Parser, Subcommand};

#[derive(Parser)]
struct Cli {
    /// Doc comment on field
    foo: Custom,
}

#[derive(Subcommand)]
enum Sub {
    /// Doc comment on variant
    Cmd {
        /// Doc comment on inner field
        bar: Custom,
    },
}

#[derive(Clone, Debug)]
struct Custom;

fn main() {
    Cli::parse();
}
