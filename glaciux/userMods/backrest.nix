{
  config,
  lib,
  pkgs,
  ...
}: {
  options.glaciux.backrest.enable = lib.mkEnableOption "backrest, web UI for restic backups";

  config = lib.mkIf config.glaciux.backrest.enable {
    systemd.user.services.backrest = {
      Unit = {
        Description = "Backrest backup orchestrator";
        After = ["default.target"];
      };
      Service = {
        ExecStart = "${lib.getExe pkgs.backrest} --restic-cmd ${lib.getExe pkgs.restic} --tray";
        Restart = "on-failure";
      };
      Install.WantedBy = ["default.target"];
    };

    home.packages = with pkgs; [
      backrest
      restic
    ];
  };
}
