{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # Unix tools
    ripgrep
    fd
    sd
    tree
    gnumake
    just
    eza
    dust
    procs
    httpie

    # Nix dev
    cachix
    nil
    nh
    nix-info
    nixpkgs-fmt

    # Dev
    bun
    (python3.withPackages (python-pkgs: [ python-pkgs.numpy ]))
    ffmpeg
    bitwarden-cli
    tokei
    hyperfine
    opencode
    rtk

    vips
    libheif
    uv

    less

    # Nix tooling
    nix-output-monitor
    nix-tree

    vscode
    zed-editor

    # macOS-specific
    alt-tab-macos
  ];

  # AltTab's own "start at login" writes a LaunchAgent pinned to its current
  # /nix/store path, which breaks once that path is garbage-collected. Start it
  # from a home-manager agent instead, which follows the store path on rebuild.
  # (AltTab stores its preferences as strings, so this must be "false", not false.)
  targets.darwin.defaults."com.lwouis.alt-tab-macos".startAtLogin = "false";
  launchd.agents.alt-tab = {
    enable = true;
    config = {
      ProgramArguments = [ "${pkgs.alt-tab-macos}/Applications/AltTab.app/Contents/MacOS/AltTab" ];
      RunAtLoad = true;
      LimitLoadToSessionType = "Aqua";
      ProcessType = "Interactive";
    };
  };

  programs = {
    bat.enable = true;
    fzf = {
      enable = true;
      # Atuin owns Ctrl-R for shell history search (see modules/home/shell.nix);
      # fzf keeps Ctrl-T/Alt-C but yields the history binding to avoid the conflict.
      historyWidget.zsh.command = "";
    };
    jq.enable = true;
    btop.enable = true;

    eza = {
      enable = true;
      icons = "auto";
      git = true;
    };

    zoxide = {
      enable = true;
      enableZshIntegration = true;
    };

  };
}
