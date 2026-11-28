{ pkgs, ... }:

{
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql;
    authentication = ''
      #type database  DBuser  auth-method
      local all       all     trust
    '';
    settings = {
      listen_addresses = "localhost";
    };
  };
}
