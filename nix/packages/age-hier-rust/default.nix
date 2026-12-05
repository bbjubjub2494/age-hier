{
  flake,
  pkgs,
}:
pkgs.rustPlatform.buildRustPackage {
  pname = "age-hier-rust";
  version = "unstable";
  src = builtins.path { path = "${flake}/rust"; };
  cargoHash = "sha256-BqD0Fqh9OXeSKMmYGBnjIk8mnDvj+lr315uS02aHmKo=";
}
