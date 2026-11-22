# See /modules/darwin/* for actual settings
# This file is just *top-level* configuration.
{ flake, ... }:

let
  inherit (flake) inputs;
  inherit (inputs) self;
in
{
  imports = [
    self.darwinModules.default
    inputs.determinate.darwinModules.default
    inputs.agenix.darwinModules.default
  ];


  nixpkgs.hostPlatform = "aarch64-darwin";

  # WireGuard to the homelab (central ActivityWatch server); peer must exist on the VPS.
  services.awTunnel = { enable = true; address = "10.0.1.3"; };
  networking.hostName = "Alexs-MacBook-Pro";

  # The Vodafone hub's resolver drops public DNS answers that point at private
  # IPs ("rebind protection"), which hides nextcloud-lan.bristermitten.me (a
  # public record -> 192.168.1.100, the homelab's LAN-direct Nextcloud). Resolve
  # just this zone via public resolvers instead: a scoped macOS resolver, so it
  # follows the laptop onto any network and no /etc/hosts edit is needed.
  environment.etc."resolver/bristermitten.me".text = ''
    nameserver 1.1.1.1
    nameserver 8.8.8.8
  '';

  # For home-manager to work.
  # https://github.com/nix-community/home-manager/issues/4026#issuecomment-1565487545
  users.users."alex".home = "/Users/alex";

  # Enable home-manager for "alex" user
  home-manager.backupFileExtension = "backup";
  home-manager.users."alex" = {
    imports = [ (self + /configurations/home/alex.nix) ];
  };

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 4;
  system.primaryUser = "alex";
  nixpkgs.config.allowUnfree = true;

  nixpkgs.config.permittedInsecurePackages = [
    # hopefully logseq will update soon
    "electron-39.8.10"
  ];

  # Personal-only casks (gaming/media/cosmetic), on top of the shared
  # list in modules/darwin/brew.nix.
  homebrew.casks = [
    "brightintosh"
    "music-presence"
    "plex"
    "prismlauncher"
    "shadow"
    "steam"
    "whatsapp"
  ];
}
