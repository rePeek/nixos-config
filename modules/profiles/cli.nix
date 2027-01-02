# CLI Home Manager profile shared by server, desktop and standalone users.
{ config, ... }:
let
  m = config.flake.modules.homeManager;
in
{
  flake.modules.homeManager.cli = {
    imports = [
      m.home-base
      m.cli-packages
      m.btop
      m.git
      m.helix
      m.shell
      m.carapace
      m.eza
      m.fish
      m.fzf
      m.nushell
      m.starship
      m.yazi
      m.zoxide
      m.zellij
    ];
  };
}
