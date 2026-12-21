{
  config,
  pkgs,
  lib,
  ...
}: let
  cfg = config.glaciux.ollama;
in {
  options.glaciux.ollama = {
    enable = lib.mkEnableOption "ollama service";
    host = lib.mkOption {
      type = lib.types.str;
      default = "0.0.0.0";
    };
    loadModels = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [];
      description = "Ollama models to pull on service start";
    };
    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.ollama-vulkan;
    };
  };
  config = lib.mkIf cfg.enable {
    services.ollama = {
      inherit (cfg) host loadModels package;
      enable = true;
    };
  };
}
