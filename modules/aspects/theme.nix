{
  inputs,
  config,
  ...
}: let
  colorscheme = config.flake.colorschemes.kanagawa-custom;
in {
  flake.modules.nixos.theme = {pkgs, ...}: {
    imports = [inputs.stylix.nixosModules.stylix];

    stylix = {
      enable = true;
      autoEnable = false;
      polarity = colorscheme.polarity;
      base16Scheme = colorscheme.palette;
      fonts = {
        monospace = {
          package = pkgs.nerd-fonts.fira-code;
          name = "FiraCode Nerd Font Mono";
        };
        sansSerif = {
          package = pkgs.roboto;
          name = "Roboto";
        };
        serif = {
          package = pkgs.libre-baskerville;
          name = "Libre Baskerville";
        };
        emoji = {
          package = pkgs.noto-fonts-color-emoji;
          name = "Noto Color Emoji";
        };
        sizes = {
          terminal = 11;
        };
      };
      icons = {
        enable = true;
        package = pkgs.adwaita-icon-theme;
        dark = "Adwaita";
      };
      cursor = {
        package = pkgs.capitaine-cursors;
        name = "capitaine-cursors";
        size = 24;
      };
      targets = {
        fontconfig.enable = true;
        font-packages.enable = true;
        gtk.enable = true;
        qt.enable = true;
      };
    };
  };

  flake.modules.homeManager.theme = {
    stylix = {
      targets = {
        bat.enable = true;
        btop.enable = true;
        fontconfig.enable = true;
        font-packages.enable = true;
        gtk = {
          enable = true;
          cursor.enable = false;
        };
        kitty.enable = true;
        nixcord.enable = true;
        obsidian.enable = true;
        qt.enable = true;
        sioyek.enable = true;
        tmux.enable = true;
        vscodium.enable = true;
      };
    };
  };
}
