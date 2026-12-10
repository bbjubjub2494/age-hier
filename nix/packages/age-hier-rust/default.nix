{
  flake,
  pkgs,
}:
pkgs.rustPlatform.buildRustPackage {
  pname = "age-hier-rust";
  version = "unstable";
  src = builtins.path { path = "${flake}/rust"; };
  cargoHash = "sha256-JCTypWat4qdVse2SgU+0kc96H0/otJvqYM6TfRaDZJU=";
}
