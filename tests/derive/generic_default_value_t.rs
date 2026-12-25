use clap::{Args, Parser};

trait Service {
    const PORT: u16;
}

struct Http;
struct Ssh;

impl Service for Http {
    const PORT: u16 = 80;
}

impl Service for Ssh {
    const PORT: u16 = 22;
}

#[derive(Args)]
struct Listen<S: Service + Send + Sync + 'static> {
    #[arg(long, default_value_t = S::PORT)]
    port: u16,
    #[arg(skip)]
    service: std::marker::PhantomData<S>,
}

#[derive(Parser)]
struct HttpCli {
    #[command(flatten)]
    listen: Listen<Http>,
}

#[derive(Parser)]
struct SshCli {
    #[command(flatten)]
    listen: Listen<Ssh>,
}

#[test]
fn generic_default_value_t_per_type_param() {
    assert_eq!(
        HttpCli::try_parse_from(["http"]).unwrap().listen.port,
        80
    );
    assert_eq!(
        SshCli::try_parse_from(["ssh"]).unwrap().listen.port,
        22
    );
}