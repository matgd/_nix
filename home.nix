{ pkgs, username, homeDirectory, ... }:

{
  home.username = username;
  home.homeDirectory = homeDirectory;

  # Do not change this value unless you understand the Home Manager release notes.
  home.stateVersion = "24.05";

  # Allow unfree packages globally
  nixpkgs.config.allowUnfree = true;

  xdg.enable = true;

  # Packages installed globally for the user profile
  home.packages = with pkgs; [
    # --- Shell & Terminal ---
    fish
    starship
    zellij

    # --- Version managers ---
    fnm
    uv

    # --- Utilities & Modern CLI replacements ---
    bat
    delta
    eza
    fd
    fzf
    git
    htop
    jq
    lazygit
    opencode
    ripgrep
    stow
    tldr
    tree
    yazi
    zoxide

    # --- Editors ---
    vim
    neovim
    helix
  ];

  # Enable and configure Zoxide (Smart cd)
  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };

  # Enable and configure Fish
  programs.fish = {
    enable = true;

    # Aliases and Abbrevations are in dotfiles repo
    shellAliases = {
      # cat = "bat --style=plain";
      # v = "nvim";
      # nvm = "echo 'use fnm instead'";
    };

    shellAbbrs = {
      # gc = "git commit";
      # gf = "git fetch";
      # gs = "git status";
      # lg = "lazygit";
    };

    interactiveShellInit = ''
      set fish_greeting  # Disable default greeting banner
      fnm env --use-on-cd --shell fish | source  # Set up 'fnm'
    '';
  };

  # Enable and configure Starship
  programs.starship = {
    enable = true;
    enableFishIntegration = true;

    settings = {
      add_newline = false;
      format = "$directory$git_branch$git_status$status$character";
      right_format = "$time";

      time = {
        disabled = false;
        format = "[$time]($style)";
        style = "bright-black";
      };

      character = {
        success_symbol = "[➜](bold green)";
        error_symbol = "[➜](bold red)";
      };

      directory = {
        truncation_length = 3;
        style = "bold cyan";
      };

      status = {
        disabled = false;
        format = "[$status]($style) ";
        style = "bold red";
        success_style = "bold green";
        map_symbol = true;
        recognize_signal_code = true;
      };

      git_branch = {
        symbol = " ";
        style = "bold purple";
        format = "on [$symbol$branch]($style) ";
      };

      git_status = {
        style = "bold yellow";
        format = "([\\[ $all_status$ahead_behind\\]]($style) )";
        ahead = "ahead:$count ";
        behind = "behind:$count ";
        diverged = "diverged:ahead:$ahead_count behind:$behind_count ";
        staged = "+$count ";
        modified = "!$count ";
        untracked = "?$count ";
        renamed = "»$count ";
        deleted = "✘$count ";
        conflicted = "=$count ";
      };
    };
  };

  # Enable Home Manager management
  programs.home-manager.enable = true;
}
