{ ... }:
{
  programs.herdr = {
    enable = true;

    settings = {
      onboarding = false;

      terminal = {
        default_shell = "nu";
        new_cwd = "current";
        shell_mode = "auto";
      };

      theme = {
        auto_switch = true;
        name = "terminal";
      };
      ui = {
        agent_panel_sort = "priority";
        sidebar_width = 32;
        status_indicators = "symbols";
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
