{ config, pkgs, ... }:

{
  # MUST HAVE FOR NON-NIXOS LINUX DISTROS:
  targets.genericLinux.enable = true;

  home.packages = with pkgs; [
    # --- Launcher ---
    rofi
  ];

  # Automatically sync desktop applications to ~/.local/share/applications
  home.file = builtins.listToAttrs (
    builtins.concatLists (
      map (pkg:
        let
          appsDir = "${pkg}/share/applications";
        in
        if builtins.pathExists appsDir then
          map (file: {
            name = ".local/share/applications/${file}";
            value = { source = "${appsDir}/${file}"; };
          }) (builtins.attrNames (builtins.readDir appsDir))
        else
          [ ]
      ) config.home.packages
    )
  );
}
