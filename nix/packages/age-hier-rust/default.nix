{
  flake,
  pkgs,
}:
pkgs.rustPlatform.buildRustPackage {
  pname = "age-hier-rust";
  version = "unstable";
  src = builtins.path { path = "${flake}/rust"; };
  cargoHash = "sha256-IM4xJvlGHSwOsqKBiMdnrHfyiAEZZs3qolX4Fp85AmA=";
}
