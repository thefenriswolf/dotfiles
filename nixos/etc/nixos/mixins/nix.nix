{
  pkgs,
  inputs,
  lib,
  ...
}:
{

  # nix copy --from ssh-ng://user@192.168.1.10 /run/current-system
  programs.nix-ld = {
    enable = true;
  };

  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/home/ro/playground/dotfiles";
  };

  nix = {
    optimise.automatic = true;
    gc = {
      automatic = false;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
    settings = {
      substituters = [
        "ssh-ng://ro@192.168.1.119?trusted=1"
        "ssh-ng://ro@192.168.1.112?trusted=1"
        "https://cache.nixos.org"
      ];
      trusted-users = [
        "root"
        "@wheel"
      ];
      allowed-users = [
        "@wheel"
        "root"
      ];
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true;
    };
  };

  nixpkgs.config = {
    allowUnfree = true;
    # rocmSupport = true;
  };
  environment.systemPackages = [
    pkgs.nixfmt
    pkgs.nixd
    pkgs.nix-tree
  ];
}
