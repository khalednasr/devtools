{ self, inputs, ... }:
let
  packages_from = pkgs: [
    self.packages.${pkgs.stdenv.hostPlatform.system}.yazi
    self.packages.${pkgs.stdenv.hostPlatform.system}.nvim
    self.packages.${pkgs.stdenv.hostPlatform.system}.tmux
    self.packages.${pkgs.stdenv.hostPlatform.system}.git

    pkgs.zoxide
    pkgs.fzf
    pkgs.direnv
    pkgs.ripgrep
    pkgs.btop
    pkgs.ncdu
    pkgs.wget
    pkgs.curl
    pkgs.gnutar
    pkgs.zip
    pkgs.unzip
    pkgs._7zz
    pkgs.sshfs
    pkgs.usbutils
    pkgs.pciutils
    pkgs.gh
    pkgs.rsyncy
    pkgs.nmap
    pkgs.starship
    pkgs.h5v
    inputs.nixpkgs-tmuxp.legacyPackages.${pkgs.stdenv.hostPlatform.system}.tmuxp
  ];
in
{
  flake-file.inputs.nix-wrapper-modules.url = "github:BirdeeHub/nix-wrapper-modules";
  flake-file.inputs.nix-wrapper-modules.inputs.nixpkgs.follows = "nixpkgs";
  flake-file.inputs.nixpkgs-tmuxp.url = "github:nixos/nixpkgs/nixos-26.05";

  perSystem =
    { pkgs, ... }:
    {
      devShells.default = pkgs.mkShell { packages = packages_from pkgs; };

      packages.default = pkgs.symlinkJoin {
        name = "devtools";
        paths = packages_from pkgs;
      };
    };
}
