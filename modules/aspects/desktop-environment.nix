{
  flake.modules.nixos.desktopEnvironment = {
    services.displayManager = {
      enable = true;
      noctalia-greeter = {
        enable = true;
        passwordlessSyncUsers = ["nuhddy"];
        settings = {
          appearance = {
            hide_logo = true;
            scheme_selector_position = "hidden";
          };
          output.refresh_rate = 144;
        };
      };
    };

    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };
  };
}
