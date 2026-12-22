{
  description = "Nix for macOS configuration";

  inputs = {
    determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/3";

    # nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-26.05-darwin";
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    # nixpkgs.url = "github:nixos/nixpkgs/df2eb5d3be61de6b883f7d6c377b859865b8e59d";

    home-manager = {
      # url = "github:nix-community/home-manager/release-26.05";
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    darwin = {
      # url = "github:lnl7/nix-darwin/nix-darwin-26.05";
      url = "github:lnl7/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flake-utils = {
      url = "github:numtide/flake-utils";
    };

    devshell = {
      url = "github:numtide/devshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sandbox = {
      url = "git+ssh://git@phabricator.guardsquare.com:2222/diffusion/194/llm-tools.git?dir=sandbox";
    };

    arc-overlay = {
      url = "git+ssh://git@phabricator.guardsquare.com:2222/source/arcanist.git?shallow=1";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-utils.follows = "flake-utils";
      };
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      flake-utils,
      devshell,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [
            devshell.overlays.default
          ];
        };
      in
      {
        formatter = pkgs.nixfmt;
        devShells.default = pkgs.devshell.mkShell {
          name = "cfg";

          packages = with pkgs; [
            nil
            nixd
          ];

          commands = [
            {
              help = "Switch to new configuration";
              name = "switch";
              command = "darwin-rebuild switch --flake .";
            }
            {
              help = "Build new configuration";
              name = "build";
              command = "darwin-rebuild build --flake .";
            }
            {
              help = "Rollback to previous version";
              name = "rollback";
              command = "darwin-rebuild --rollback";
            }
            {
              help = "Garbage collection";
              name = "gc";
              command = "
                sudo nix profile wipe-history --profile /nix/var/nix/profiles/system
                sudo nix store gc
                sudo nix-collect-garbage -d
                sudo nix-store --optimise
              ";
            }
            {
              help = "Show history";
              name = "history";
              command = "nix profile history --profile /nix/var/nix/profiles/system";
            }
          ];
        };
      }
    )
    // {
      darwinConfigurations = (
        import ./hosts/macbook-gs (inputs // {
          inherit self;
          username = "cedric.meukens";
          useremail = "cedric.meukens@guardsquare.com";
        })
      );
    };
}
