use age_hier::Node;
use clap::{arg, command, value_parser, ArgAction};
use std::env;
use std::io::{self, Write};

fn main() -> Result<(), String> {
    let cmd = command!()
        .arg(
            arg!(-i --index [index] "index of private key to derive")
                .value_parser(value_parser!(u32))
                .default_value("0"),
        )
        .arg(arg!(--legacy "use legacy scheme").action(ArgAction::SetTrue))
        .get_matches();
    let i = *cmd.get_one::<u32>("index").unwrap();
    if i >= 1 << 31 {
        return Err("index out of range (maximum 2**31)".to_string());
    }
    let legacy = cmd.get_flag("legacy");
    fn input(prompt: &str) -> Result<String, io::Error> {
        let mut stderr = io::stderr();
        let mut buffer = String::new();
        stderr.write_all(prompt.as_bytes())?;
        stderr.flush()?;
        io::stdin().read_line(&mut buffer)?;
        Ok(String::from(buffer.trim()))
    }
    let mnemonic = input("enter mnemonic: ").map_err(|e| format!("io error: {e}"))?;
    let passphrase = input("enter passphrase: ").map_err(|e| format!("io error: {e}"))?;
    let n = Node::from_mnemonic(&mnemonic, &passphrase)
        .map_err(|e| format!("invalid mnemonic: {e}"))?;
    println!(
        "{}",
        n.derive_private_key_bech32(&[44, 753, 0, 0, i], legacy)
    );
    Ok(())
}
