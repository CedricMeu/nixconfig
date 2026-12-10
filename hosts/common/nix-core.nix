{
  lib,
  sandbox,
  arc-overlay,
  ...
}:
{
  # Allow unfree packages
  nixpkgs.config = {
    allowUnfree = true;
    allowAliases = true;
  };

  nixpkgs.overlays = [
    arc-overlay.overlays.default
    sandbox.overlays.default
    sandbox.overlays.agents
  ];

  # Manage the nix installation our selves.
  nix = {
    enable = false;

    # do garbage collection weekly to keep disk usage low
    gc = {
      automatic = lib.mkDefault false;
      options = lib.mkDefault "--delete-older-than 7d";
    };

    settings = {
      substituters = [
        "https://nix-community.cachix.org"
        "https://cache.nixos.org"
        "https://mirrors.ustc.edu.cn/nix-channels/store"
      ];

      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];

      # Optimise build security and user permissions
      trusted-users = [ "root" "@admin" ];

      # Fallback to building from source if the cache is down
      connect-timeout = 5;

      # enable flakes globally
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      auto-optimise-store = true;
    };
  };
}
