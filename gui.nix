{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # --- Editors ---
    vscodium
    obsidian

    # --- Terminal ---
    kitty

    # --- Music ---
    spotify
  ];
}
