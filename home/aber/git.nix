# Git. Generates ~/.config/git/config.
{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;

    # Everything under `settings` maps 1:1 to git config: `section.key = value`.
    settings = {
      user.name = "Alp Berkman";
      user.email = "alpberkman@gmail.com";
    };
  };
}
