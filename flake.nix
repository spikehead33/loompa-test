# Provisioned by the software factory Build Engineer
#
# No build/test commands were auto-detected for this repository, so the
# devShell provides a lean, general-purpose toolchain. Extend `packages`
# with project-specific tools once a real build system lands.
{
  description = "loompa-test reproducible dev environment";

  inputs = {
    # Pinned to a stable nixpkgs release for reproducible builds.
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-25.05";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      devShells = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              git
              gnumake
              gcc
              python3
              nodejs
            ];

            shellHook = ''
              echo "loompa-test devShell: nixpkgs-25.05"
            '';
          };
        });
    };
}
