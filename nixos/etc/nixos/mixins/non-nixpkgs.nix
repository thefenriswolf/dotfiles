{
  inputs,
  lib,
  config,
  pkgs,
  ...
}:
{
  imports = [
    inputs.nix-flatpak.nixosModules.nix-flatpak
  ];

  # auto-enable appimage-run
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  services.flatpak = {
    enable = true;
    # update = {
    #   onActivation = true;
    #   auto.enable = false;
    # };
    packages = [
      "re.sonny.Tangram"
      "com.github.tchx84.Flatseal"
      "io.github.giantpinkrobots.flatsweep"
      "org.zotero.Zotero"
    ];
  };
  systemd.services.flatpak-repo = {
    # wantedBy = [ "multi-user.target" ];
    wants = [ "graphical.target" ];
    path = [ pkgs.flatpak ];
    script = ''
      flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
    '';
  };
}
