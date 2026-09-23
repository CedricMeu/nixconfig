{ ... }:
{
  programs.opencode = {
    enable = true;

    tui = {
      theme = "github";
    };

    settings = {
      # plugin = ["@plannotator/opencode@latest"];
    };
  };
}
