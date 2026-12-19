{
  flake,
  pkgs,
}:
pkgs.rustPlatform.buildRustPackage {
  pname = "age-hier-rust";
  version = "unstable";
  src = builtins.path { path = "${flake}/rust"; };
  cargoHash = "sha256-5ZX5DDsyjPMxHm8+idG5qZUwXrKhfdKjf4TLzRQaz08=";
}
