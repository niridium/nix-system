{
  config,
  lib,
  ...
}: {
  options.glaciux.ssh.enable = lib.mkEnableOption "ssh";
  config = lib.mkIf config.glaciux.ssh.enable {
    services.ssh-agent.enable = true;
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "cronos" = {
          hostname = "100.72.107.3";
          user = "amalthea";
        };
        "storage-box-1" = {
          hostname = "u651371.your-storagebox.de";
          user = "u651371";
          port = 23;
        };
        "codeberg.org" = {
          hostname = "codeberg.org";
          user = "git";
        };
        "github.com" = {
          hostname = "github.com";
          user = "git";
        };
      };
      extraOptionOverrides = {
        "PasswordAuthentication" = "no";
        "KbdInteractiveAuthentication" = "no";
      };
    };
  };
}
