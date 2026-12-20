{
  flake,
  pkgs,
}:
pkgs.rustPlatform.buildRustPackage {
  pname = "age-hier-rust";
  version = "unstable";
  src = builtins.path { path = "${flake}/rust"; };
  cargoHash = "sha256-1ZNslIIvNZQA2GxB2bOi8PSL8Q17zuXXZzqc25tYKLs=";
}
