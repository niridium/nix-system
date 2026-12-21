{
  config,
  lib,
  ...
}: let
  cfg = config.glaciux.hardware;
in {
  options.glaciux.hardware = {
    enable = lib.mkEnableOption "hardware configurations";
    laptop.enable = lib.mkEnableOption "laptop features";
    wireless.enable = lib.mkEnableOption "wireless connectivity";
    graphics32Bit = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable 32-bit graphics libraries (Wine, Steam, etc.)";
    };
  };
  config = lib.mkIf cfg.enable {
    powerManagement.powertop.enable = cfg.laptop.enable;
    hardware = {
      enableRedistributableFirmware = true;
      bluetooth.enable = cfg.wireless.enable;
      graphics = {
        enable = true;
        enable32Bit = cfg.graphics32Bit;
      };
    };
    services = lib.mkIf cfg.laptop.enable {
      upower.enable = true; # Battery report
      fprintd.enable = true; # Fingerprint reader
    };
    networking.networkmanager.wifi = {
      powersave = cfg.laptop.enable;
      macAddress = "stable-ssid";
    };
  };
}
