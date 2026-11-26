# User accounts.
{ config, pkgs, ... }:

{
  users.users.aber = {
    isNormalUser = true;
    description = "Alp Berkman";
    extraGroups = [ "networkmanager" "wheel" ];
    # Packages live in home-manager: see home/aber/default.nix
  };

  # home-manager: per-user config (dotfiles, user programs), applied on nixos-rebuild.
  home-manager = {
    useGlobalPkgs = true;          # use the system's pkgs (incl. allowUnfree)
    useUserPackages = true;        # install home.packages into the user profile
    backupFileExtension = "hm-backup"; # rename clashing dotfiles instead of failing
    users.aber = import ../home/aber;
  };
}
