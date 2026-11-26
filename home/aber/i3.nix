# i3 window manager. Generates ~/.config/i3/config.
# Translated from the old T480 config. Keys call scripts in ~/.config/utils
# (see ./utils), which can be edited without a rebuild.
{ config, lib, pkgs, ... }:

let
  mod = "Mod4"; # Super / Windows key
  font = {
    names = [ "Terminess Nerd Font" ];
    size = 12.0;
  };
  utils = "${config.xdg.configHome}/utils"; # symlink to ./utils, see default.nix
  keys = "${utils}/keybindings";
  apps = "${utils}/applications";

  # Workspaces 1..10; workspace 10 lives on the 0 key.
  workspaces = map toString (lib.range 1 10);
  wsKey = ws: if ws == "10" then "0" else ws;

  # { "Mod4+1" = "workspace 1"; ... "Mod4+0" = "workspace 10"; }
  switchToWorkspace = lib.listToAttrs (map (ws:
    lib.nameValuePair "${mod}+${wsKey ws}" "workspace ${ws}") workspaces);

  # { "Mod4+Shift+1" = "move container to workspace 1"; ... }
  moveToWorkspace = lib.listToAttrs (map (ws:
    lib.nameValuePair "${mod}+Shift+${wsKey ws}" "move container to workspace ${ws}") workspaces);
in
{
  # Font used by i3 (and the bar).
  home.packages = [ pkgs.nerd-fonts.terminess-ttf ];
  fonts.fontconfig.enable = true; # let fontconfig find fonts in home.packages

  xsession.windowManager.i3 = {
    enable = true;

    config = {
      modifier = mod;
      fonts = font;

      # No title bars, 2px border (old: default_border pixel).
      window.titlebar = false;
      window.border = 2;
      window.commands = [
        { criteria = { instance = "popup"; }; command = "floating enable"; }
      ];

      floating.modifier = mod; # Mod + drag moves floating windows

      # Replaces home-manager's default keybindings entirely, so only
      # what's listed here exists.
      keybindings = {
        # Apps
        "${mod}+Return" = "exec ${apps}/term.sh";
        "${mod}+d" = "exec ${apps}/launcher.sh";
        "${mod}+p" = "exec lxterminal -e tmux a";
        "${mod}+Shift+q" = "kill";

        # Focus (vim keys + arrows)
        "${mod}+h" = "focus left";
        "${mod}+j" = "focus down";
        "${mod}+k" = "focus up";
        "${mod}+l" = "focus right";
        "${mod}+Left" = "focus left";
        "${mod}+Down" = "focus down";
        "${mod}+Up" = "focus up";
        "${mod}+Right" = "focus right";

        # Move windows
        "${mod}+Shift+h" = "move left";
        "${mod}+Shift+j" = "move down";
        "${mod}+Shift+k" = "move up";
        "${mod}+Shift+l" = "move right";
        "${mod}+Shift+Left" = "move left";
        "${mod}+Shift+Down" = "move down";
        "${mod}+Shift+Up" = "move up";
        "${mod}+Shift+Right" = "move right";

        # Layout
        "${mod}+v" = "split v";
        "${mod}+b" = "split h";
        "${mod}+f" = "fullscreen toggle";
        "${mod}+s" = "layout stacking";
        "${mod}+w" = "layout tabbed";
        "${mod}+e" = "layout toggle split";
        "${mod}+space" = "floating toggle";

        # Workspaces (1-10 are generated above)
        "${mod}+Tab" = "workspace back_and_forth";
        "${mod}+Shift+Tab" = "workspace 10";
        "${mod}+Prior" = "workspace prev"; # Page Up
        "${mod}+Next" = "workspace next";  # Page Down

        # i3 itself
        "${mod}+Shift+c" = "reload";
        "${mod}+Shift+r" = "restart";
        "${mod}+Shift+e" = "exec i3-nagbar -t warning -m 'Exit i3? This ends your X session.' -B 'Yes, exit i3' 'i3-msg exit'";
        "${mod}+r" = "mode resize";

        # Media keys
        "XF86AudioMute" = "exec ${keys}/XF86AudioMute.sh";
        "XF86AudioLowerVolume" = "exec ${keys}/XF86AudioLowerVolume.sh";
        "XF86AudioRaiseVolume" = "exec ${keys}/XF86AudioRaiseVolume.sh";
        "XF86AudioMicMute" = "exec ${keys}/XF86AudioMicMute.sh";
        "XF86MonBrightnessDown" = "exec ${keys}/XF86MonBrightnessDown.sh";
        "XF86MonBrightnessUp" = "exec ${keys}/XF86MonBrightnessUp.sh";
        "XF86Display" = "exec ${keys}/XF86Display.sh";
        "XF86WLAN" = "exec ${keys}/XF86WLAN.sh";
        "XF86Tools" = "exec ${keys}/XF86Tools.sh";
        "XF86Bluetooth" = "exec ${keys}/XF86Bluetooth.sh";
        "XF86Favorites" = "exec ${keys}/XF86Favorites.sh";
        "XF86Launch1" = "exec ${keys}/XF86Launch1.sh";

        # Bare F-keys (no modifier)
        "F1" = "exec ${keys}/F1.sh";
        "F2" = "exec ${keys}/F2.sh";
        "F3" = "exec ${keys}/F3.sh";
        "F4" = "bar mode toggle";
        "F5" = "exec ${keys}/F5.sh";
        "F6" = "exec ${keys}/F6.sh";
        "F7" = "exec ${keys}/F7.sh";
        "F8" = "exec ${keys}/F8.sh";
        "F9" = "exec ${keys}/F9.sh";
        "F10" = "exec ${keys}/F10.sh";
        "F11" = "exec ${keys}/F11.sh";
        "F12" = "exec ${keys}/F12.sh";
        "Print" = "exec ${keys}/Print.sh";
        "End" = "exec ${keys}/End.sh";
      } // switchToWorkspace // moveToWorkspace;

      modes.resize = {
        "h" = "resize shrink width 10 px or 10 ppt";
        "j" = "resize grow height 10 px or 10 ppt";
        "k" = "resize shrink height 10 px or 10 ppt";
        "l" = "resize grow width 10 px or 10 ppt";
        "Left" = "resize shrink width 10 px or 10 ppt";
        "Down" = "resize grow height 10 px or 10 ppt";
        "Up" = "resize shrink height 10 px or 10 ppt";
        "Right" = "resize grow width 10 px or 10 ppt";
        "Return" = "mode default";
        "Caps_Lock" = "mode default";
        "${mod}+r" = "mode default";
      };

      # Workspace bar only: no status text (no i3status).
      bars = [
        {
          position = "top";
          fonts = font; # home-manager's bar default is monospace 8
          statusCommand = null;
          trayOutput = null; # i3's default: tray (nm-applet, blueman) shown normally
        }
      ];
    };
  };
}
