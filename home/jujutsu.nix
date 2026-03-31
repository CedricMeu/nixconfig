{ ... }:
{
  programs = {
    delta.enableJujutsuIntegration = true;

    jujutsu = {
      enable = true;

      settings = {
        ui = {
          conflict-marker-style = "git";
          default-command = "log";
        };
      };
    };
  };
}
