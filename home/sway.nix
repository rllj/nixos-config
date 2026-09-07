{ lib, ... }:
{
  wayland.windowManager.sway = {
    enable = true;
    package = null;
    wrapperFeatures.gtk = true; 
    extraConfig = lib.fileContents ../../.config/sway/config;
  };
}
