{
  flake,
  pkgs,
}:
pkgs.rustPlatform.buildRustPackage {
  pname = "age-hier-rust";
  version = "unstable";
  src = builtins.path { path = "${flake}/rust"; };
  cargoHash = "sha256-8Ayzz8BKlupSIyil92sM/7hIcGT8V9OoL1rtqZCLhkw=";
}
