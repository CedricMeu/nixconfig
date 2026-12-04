{ ... }:
{
  programs.ghostty = {
    enable = true;
    package = null;
    settings = {
      theme="Atom One Light";
      font-family="Menlo Regular";
      command = "/etc/profiles/per-user/cedric.meukens/bin/nu --login --interactive";
    };
  };
}
