{
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
  };

  outputs =
    {
      self,
      nixpkgs,
    }:
    let
      inherit (nixpkgs) lib;
      forAllSystems = lib.genAttrs lib.systems.flakeExposed;
    in
    {
      formatter = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        pkgs.writeShellScriptBin "dprint-fmt" ''
          exec "${pkgs.lib.getExe pkgs.dprint}" fmt "$@"
        ''
      );
      devShells = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShellNoCC {
            # Correct pkgs versions in the nixd inlay hints.
            # Use the flake input store path instead of pkgs.path (a path value) to avoid re-copying nixpkgs into the store.
            env.NIX_PATH = "nixpkgs=${nixpkgs}";

            buildInputs = (
              with pkgs;
              [
                # https://github.com/NixOS/nix/issues/730#issuecomment-162323824
                bashInteractive
                findutils # xargs
                nixd
                go-task

                dprint
                rumdl
                typos

                smeagol # https://github.com/NixOS/nixpkgs/pull/399974
              ]
            );
          };
        }
      );
    };
}
