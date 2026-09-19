{ lib, ... }:
{
  wayland.windowManager.sway = {
    enable = true;
    package = null;
    wrapperFeatures.gtk = true; 
    config = null;
    extraConfig = lib.fileContents ./sway.config;
  };
}
