{
  flake,
  pkgs,
}:
pkgs.rustPlatform.buildRustPackage {
  pname = "age-hier-rust";
  version = "unstable";
  src = builtins.path { path = "${flake}/rust"; };
  cargoHash = "sha256-nIL7C0NIcaYcO6FJc2iRmbuc5aoAxNLNScvxwzSNXlw=";
}
