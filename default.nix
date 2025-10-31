{
  pkgs ? import <nixpkgs> { },
}:
{
  native = pkgs.callPackage ./package.nix { };
  gnu64 = pkgs.pkgsCross.gnu64.callPackage ./package.nix { };
  aarch64-multiplatform = pkgs.pkgsCross.aarch64-multiplatform.callPackage ./package.nix { };
}
