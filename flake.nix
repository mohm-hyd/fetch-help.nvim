{
  description = "fetch-help.nvim testing dev shell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    wrappers.url = "github:BirdeeHub/nix-wrapper-modules";
  };

  outputs = {
    self,
    nixpkgs,
    ...
  } @ inputs: let
    # Define the systems you want to support
    supportedSystems = ["x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"];

    # A helper function to generate outputs for each system
    # It imports nixpkgs for the system and passes the resulting 'pkgs' to the function 'f'
    forAllSystems = f: nixpkgs.lib.genAttrs supportedSystems (system: f (import nixpkgs {inherit system;}));
  in {
    packages = forAllSystems (
      pkgs: let
        pandoc = pkgs.stdenv.mkDerivation {
          pname = "pandoc";
          version = "3.10.2";

          src = pkgs.fetchurl {
            url = "https://github.com/jgm/pandoc/releases/download/3.10.2/pandoc-3.10.2-linux-amd64.tar.gz";
            hash = "sha256:c7edd535941c48be6a362081a748272837de81ae11777202d9c341d3d8261c9a";
          };

          nativeBuildInputs = [
            pkgs.gnutar
            pkgs.gzip
          ];

          installPhase = ''
            mkdir -p $out/bin
            cp bin/pandoc $out/bin/pandoc
          '';
        };

        pkgList = with pkgs; [
          pandoc
          lua5_1
          tree-sitter
          ripgrep
          gcc
          fzf
          gnumake
          luarocks
        ];
      in {
        default = inputs.wrappers.wrappers.neovim.wrap {
          inherit pkgs;

          env = {
            "CONFIG_ROOT" = ./tests/.;
            "NVIM_APPNAME" = "nvim-fetch-help";
          };

          runtimePkgs = pkgList;

          settings.config_directory = ./.;
        };
      }
    );
  };
}
