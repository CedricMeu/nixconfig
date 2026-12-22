{ pkgs, ... }:
{
  environment.systemPackages = [
    # CLI tools
    pkgs.ripgrep
    pkgs.yq-go

    # VCSs
    pkgs.git
    pkgs.jujutsu

    # Misc
    pkgs.wget
    pkgs.jj-starship
    pkgs.ideviceinstaller
    pkgs.fastlane
    pkgs.graphviz
    pkgs.glow

    # Some google stuff
    (pkgs.google-cloud-sdk.withExtraComponents [
      pkgs.google-cloud-sdk.components.gke-gcloud-auth-plugin
    ])

    pkgs.skills

    # LLM stuff
    # All these are derived through the sandbox overlays.
    pkgs.sandbox
    pkgs.pi
    pkgs.codex
    pkgs.opencode
    pkgs.claude-code

    pkgs.arcanist
  ];

  homebrew = {
    enable = true;

    global.brewfile = true;

    onActivation = {
      autoUpdate = true;
      cleanup = "zap";
    };

    taps = [
      {
        name = "nikitabobko/tap";
        trusted = true;
      }
      {
        name = "hewigovens/tap";
        trusted = true;
      }
    ];

    brews = [
      "sane-backends"
      "libgphoto2"
    ];

    casks = [
      "logi-options+"

      "android-studio"

      "slack"

      "brave-browser"

      "docker-desktop"

      "tailscale-app"

      "tableplus"
      "zed"

      # "aerospace"

      "affinity"

      # "ghostty"
    ];

    masApps = {
      Xcode = 497799835;
      Amphetamine = 937984704;
    };
  };
}
