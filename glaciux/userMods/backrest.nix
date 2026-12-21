{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.glaciux.backrest;
in {
  options.glaciux.backrest.enable = lib.mkEnableOption "backrest, web UI for restic backups";
  config = lib.mkIf cfg.enable {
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
