{
  flake,
  pkgs,
}:
pkgs.rustPlatform.buildRustPackage {
  pname = "age-hier-rust";
  version = "unstable";
  src = builtins.path { path = "${flake}/rust"; };
  cargoHash = "sha256-nSwEVpAgDNvwwUktzmdTRWzC3d9Yc7jd9vOyOAFXd7c=";
}
