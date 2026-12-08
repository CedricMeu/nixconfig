{ ... }:
{
  programs.opencode = {
    enable = true;

    tui = {
      theme = "one-dark";
      mode = "light";
      prompt.paste = "full";
      session = {
        sidebar = "hide";
      };
    };

    settings = {
      plugins = ["@plannotator/opencode@latest"];
    };
  };
}
