{
  config,
  pkgs,
  lib,
  ...
}: let
  cfg = config.glaciux.llamaCpp;
in {
  options.glaciux.llamaCpp = {
    enable = lib.mkEnableOption "llama.cpp HTTP server";
    modelsDir = lib.mkOption {
      type = lib.types.str;
      description = "Directory containing model files";
    };
    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.llama-cpp-cuda;
      description = "llama-cpp package to use";
    };
    host = lib.mkOption {
      type = lib.types.str;
      default = "127.0.0.1";
    };
    port = lib.mkOption {
      type = lib.types.int;
      default = 12400;
    };
    extraSettings = lib.mkOption {
      type = lib.types.attrs;
      default = {};
      description = "Extra settings merged into services.llama-cpp.settings";
    };
  };
  config = lib.mkIf cfg.enable {
    services.llama-cpp = {
      inherit (cfg) package;
      enable = true;
      settings =
        {
          models-dir = cfg.modelsDir;
          inherit (cfg) host port;
          no-models-autoload = true;
          jinja = true;
          c = 100000;
          n-cpu-moe = 28;
          load-mode = "none";
          flash-attn = "on";
        }
        // cfg.extraSettings;
    };
  };
}
