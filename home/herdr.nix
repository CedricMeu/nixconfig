{ ... }:
{
  programs.herdr = {
    enable = true;

    settings = {
      onboarding = false;

      terminal = {
        default_shell = "nu";
        shell_mode = "auto";
        new_cwd = "follow";
      };

      theme = {
        auto_switch = true;
        name = "one-light";
      };
      ui = {
        agent_panel_sort = "priority";
        sidebar_width = 32;
        status_indicators = "symbols";
        pane_borders = "off";
        sound = {
          enabled = true;
        };
        toast = {
          delivery = "system";
        };
      };
    };
  };
}
