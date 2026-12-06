# Niri, a scrollable-tiling Wayland compositor, as an extra GDM session.
# Opt-in per host (only latitude5400 imports it so far), like vm.nix and
# hermes.nix: GNOME stays the default login session, so a broken niri never
# locks anyone out of the machine.
_:

{
  programs.niri.enable = true;

  # The niri module pins niri as GDM's default session (mkDefault). Pin GNOME
  # back so niri is only used when picked from the login screen's session
  # menu, keeping GNOME as the fallback.
  services.displayManager.defaultSession = "gnome";
}
