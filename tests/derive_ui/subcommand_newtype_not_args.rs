use clap::Subcommand;

struct NotArgs;

#[derive(Subcommand)]
enum Sub {
    Unit(NotArgs),
}

fn main() {}
