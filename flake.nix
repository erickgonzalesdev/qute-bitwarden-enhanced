{
  description = "Enhanced Bitwarden userscript for qutebrowser";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      packages = forAllSystems (
        pkgs:
        let
          userscript = pkgs.callPackage ./package.nix { };
        in
        {
          qute-bitwarden-enhanced = userscript;
          # `nix profile install` of the default package puts `bw` on PATH so
          # `bw login` works. The userscript wrapper's PATH is not the shell's.
          default = pkgs.symlinkJoin {
            name = "qute-bitwarden-enhanced-with-cli";
            paths = [
              userscript
              pkgs.bitwarden-cli
            ];
            meta.mainProgram = "qute-bitwarden-enhanced";
          };
        }
      );

      homeManagerModules.default = ./module.nix;
    };
}
