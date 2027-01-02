{
  lib,
  rustPlatform,
  src,
}:

let
  manifest = (lib.importTOML ./Cargo.toml).package;
in
rustPlatform.buildRustPackage {
  pname = manifest.name;
  inherit (manifest) version;
  inherit src;

  cargoLock.lockFile = ./Cargo.lock;
  cargoBuildFlags = [
    "--bin"
    "pelers"
  ];

  meta = {
    inherit (manifest) description;
    homepage = manifest.repository;
    license = with lib.licenses; [
      mit
      asl20
    ];
    mainProgram = "pelers";
  };
}
