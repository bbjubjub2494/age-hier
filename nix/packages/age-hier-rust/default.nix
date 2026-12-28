{
  flake,
  pkgs,
}:
pkgs.rustPlatform.buildRustPackage {
  pname = "age-hier-rust";
  version = "unstable";
  src = builtins.path { path = "${flake}/rust"; };
  cargoHash = "sha256-zGNBgBus8XnICBB9kurLCy1URZc7J2oayBf6Obc8fnQ=";
}
