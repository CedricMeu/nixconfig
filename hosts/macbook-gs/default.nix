inputs@{
  self,
  username,
  useremail,
  darwin,
  home-manager,
  ...
}:
let
  system = "aarch64-darwin";
  hostname = "GS-CWQDNFNMVX";

  specialArgs = inputs // {
    inherit username useremail hostname;
  };
in
{
  "${hostname}" = darwin.lib.darwinSystem {
    inherit system specialArgs;

    modules = [
      inputs.determinate.darwinModules.default
      ({ ... }: {
        # Enable the Determinate Nix module
        determinateNix.enable = true;
      })

      ../common
      ../common/darwin
      ./system.nix

      (self + /apps/work.nix)

      home-manager.darwinModules.home-manager
      {
        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
        home-manager.extraSpecialArgs = specialArgs;
        home-manager.users.${username} = import ../../home;
        home-manager.backupFileExtension = "bkp";
      }
    ];
  };
}
