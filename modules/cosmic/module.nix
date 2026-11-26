{ ... }:

{
  options = { };
  config = {
    # NOTE: Do NOT enable multiple greeters at the same time.
    # services.displayManager.cosmic-greeter.enable = true;

    services.desktopManager.cosmic = {
      enable = true;
      xwayland.enable = true;
    };
  };
}
