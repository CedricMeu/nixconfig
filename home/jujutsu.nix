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
          diff-args = [
            "--color=always"
            "$left"
            "$right"
          ];
          diff-formatter = "difft";
        };

        aliases = {
          nt = [
            "new"
            "trunk()"
          ];
          rt = [
            "rebase"
            "-s"
            "@"
            "-o"
            "trunk()"
          ];
          arc = [
            "util"
            "exec"
            "--"
            "jj-arc"
          ];
          sync = [
            "rebase"
            "-b"
            "mine() ~ ::trunk()"
            "-o"
            "trunk()"
          ];
        };
      };
    };
  };
}
