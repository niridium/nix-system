{
  config,
  pkgs,
  lib,
  ...
}: let
  cfg = config.glaciux.nixLd;
in {
  options.glaciux.nixLd.enable = lib.mkEnableOption "nix-ld";
  config = lib.mkIf cfg.enable {
    programs.nix-ld = {
      enable = true;
      libraries = with pkgs; [
        SDL2
        libGL
        libGLU
        libx11
        libxxf86vm
        libxrandr
        libxi
        openal
        glibc_multi
        libcap
        extest
      ];
    };
  };
}
