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

    # A java runtime
    zulu

    # formatter for a while
    typstyle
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
    ];

    casks = [
      "logi-options+"

      "vscodium"
      "android-studio"

      "slack"

      "google-chrome"
      "firefox"
      "firefox@developer-edition"

      "docker-desktop"

      "tailscale-app"

      "microsoft-teams"
      "microsoft-powerpoint"
      "microsoft-word"

      "intellij-idea-ce"
      "tableplus"
      "zed"

      "zotero"
      "affine"

      "minecraft"

      "aerospace"

      "affinity"

      "lm-studio"

      "jayjay"
    ];

    masApps = {
      Xcode = 497799835;
    };
  };
}
