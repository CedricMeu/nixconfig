{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # CLI tools
    edir
    ripgrep
    yq-go

    # VCSs
    git
    jujutsu

    # Misc
    comma
    wget
    jj-starship

    # Some google stuff
    (pkgs.google-cloud-sdk.withExtraComponents [
      pkgs.google-cloud-sdk.components.gke-gcloud-auth-plugin
    ])
  ];

  homebrew = {
    enable = true;

    global.brewfile = true;

    onActivation = {
      autoUpdate = true;
      cleanup = "zap";
    };

    taps = [
      "homebrew/services"
      "nikitabobko/tap"
      "hewigovens/tap"
    ];

    brews = [
      "ideviceinstaller"
      "fastlane"
      "graphviz"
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

      "minecraft"

      "aerospace"

      "affinity"

      "lm-studio"

      "microsoft-word"
    ];

    masApps = {
      Xcode = 497799835;
    };
  };
}
