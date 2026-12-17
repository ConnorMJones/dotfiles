{ pkgs, ... }:
{
  imports = [
    ./dev/tmux.nix
    ./dev/typst.nix
    ./dev/docker.nix
    ./dev/claude.nix
    ./dev/codex.nix
    ./dev/antigrav.nix
  ];
  environment.variables.EDITOR = "hx";

  programs = {
    git = {
      enable = true;
    };
  };

  environment.systemPackages = with pkgs; [
    curl
    btop
    clang
    gcc
    bash
    nixfmt-tree
    sqlite
    rustup
    gnumake
    tracy
    yt-dlp
    ffmpeg-full
    nixfmt
    nixd
    p7zip
    helix
    nvtopPackages.full
    ripgrep
    ripgrep-all
    poppler
    zed-editor
  ];
}
