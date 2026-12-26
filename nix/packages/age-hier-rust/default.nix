{
  flake,
  pkgs,
}:
pkgs.rustPlatform.buildRustPackage {
  pname = "age-hier-rust";
  version = "unstable";
  src = builtins.path { path = "${flake}/rust"; };
  cargoHash = "sha256-NGf46PFWYnYap3D2gPT2RE2+2VPL8kcNhAJfATkS1+Y=";
}
