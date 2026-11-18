{
  # inputs,
  pkgs,
  ...
}:
{
  # imports = [
  #   inputs.stylix.nixosModules.stylix
  # ];
  #
  # stylix = {
  #   enable = false;
  #   autoEnable = false;
  #   # polarity = "dark";
  #   targets = {
  #     regreet.enable = false;
  #     gnome.enable = true;
  #   };
  # fonts = {
  #   serif = {
  #     package = pkgs.dejavu_fonts;
  #     name = "DejaVu Serif";
  #   };
  #   sansSerif = {
  #     package = pkgs.dejavu_fonts;
  #     name = "DejaVu Sans";
  #   };
  #   monospace = {
  #     package = pkgs.dejavu_fonts;
  #     name = "DejaVu Sans Mono";
  #   };
  #   emoji = {
  #     package = pkgs.noto-fonts-color-emoji;
  #     name = "Noto Color Emoji";
  #   };
  # };
  # };

  environment.systemPackages = [
    pkgs.catppuccin-gtk
  ];

  fonts = {
    fontDir.enable = true;
    packages = with pkgs; [
      paper-icon-theme
      numix-cursor-theme
      quintom-cursor-theme

      adwaita-fonts
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
      liberation_ttf
      fira-code
      fira-code-symbols
      dina-font
      proggyfonts
      jetbrains-mono
      nerd-fonts.fira-code
      nerd-fonts.ubuntu
      corefonts
      vista-fonts
      nerd-font-patcher
    ];
  };
}
