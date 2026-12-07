{
  flake,
  pkgs,
}:
pkgs.rustPlatform.buildRustPackage {
  pname = "age-hier-rust";
  version = "unstable";
  src = builtins.path { path = "${flake}/rust"; };
  cargoHash = "sha256-0IZ3XrX8IUV7E6uQfhEQB97ZHwKckTRKzJslD6Soh+w=";
}
