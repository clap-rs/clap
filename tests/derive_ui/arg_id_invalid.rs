use clap::Parser;

#[derive(Parser)]
struct Cli {
    #[arg(id = clap::Id::from("foo"), short)]
    flag: bool,
}

fn main() {
    Cli::parse();
}
