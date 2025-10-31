{
  lib,
  rustPlatform,
}:
let
  fs = lib.fileset;
  cargoMeta = lib.importTOML ./Cargo.toml;
  cargoPackage = cargoMeta.package;
in
rustPlatform.buildRustPackage {
  pname = cargoPackage.name;
  version = cargoPackage.version;
  src = fs.toSource {
    root = ./.;
    fileset = fs.intersection (fs.gitTracked ./.) (
      fs.unions [
        ./src
        ./build.rs
        ./Cargo.lock
        ./Cargo.toml
      ]
    );
  };
  cargoLock.lockFile = ./Cargo.lock;
}
