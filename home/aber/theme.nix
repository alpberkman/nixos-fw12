{ config, pkgs, ... }:

{
  gtk = {
    enable = true;
    theme = {
      name = "Greybird";
      package = pkgs.greybird;
    };
    iconTheme = {
      name = "elementary-xfce";
      package = pkgs.elementary-xfce-icon-theme;
    };
  };

  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";

  xresources.properties."Xft.dpi" = 120;

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
  };
}
