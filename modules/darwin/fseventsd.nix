{
  # Finder re-lists /nix/store on every FSEvent once it has followed a store
  # symlink. The undocumented `ignore` marker stops fseventsd watching the volume.
  # Takes effect after a reboot.
  # https://sandydoo.me/writing/2026-12-finder-on-macos-is-slowing-down-your-nix-builds/
  system.activationScripts.postActivation.text = ''
    mkdir -p /nix/.fseventsd
    rm -f /nix/.fseventsd/no_log # takes precedence over `ignore`
    touch /nix/.fseventsd/ignore
  '';
}
