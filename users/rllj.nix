{ inputs, pkgs, ... }:
let
  inherit (pkgs.stdenv.hostPlatform) system;
in
{
  users.users.rllj = {
    isNormalUser = true;
    description = "rllj";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    shell = pkgs.zsh;
    packages = with pkgs; [
      ghostty
      alacritty
      discord
      spotify
      atuin
      alejandra
      nil
      stylua
      gopls
      tree
      gnumake
      ninja
      ffmpeg
      python3
      hyperfine
      perf
      cargo
      rust-analyzer
      inputs.neovim-nightly-overlay.packages.${system}.default
      inputs.firefox.packages.${system}.firefox-nightly-bin
      inputs.zig.packages.${system}."0.16.0"
      inputs.zls.packages.${system}.default
      inputs.awww.packages.${system}.awww
      inputs.waybar.packages.${system}.waybar
      samply
      gimp
      xxd
      gtypist
      direnv
      bat
      fd
      fzf
      cloc
      feh
      rofi
      sway-contrib.grimshot
      inputs.xmcl.packages."${system}".default
    ];
  };
}
