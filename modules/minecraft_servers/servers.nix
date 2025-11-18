{
  modulesPath,
  lib,
  pkgs,
  inputs,
  ...
} @ args:
{
  services.minecraft-servers = {
    enable = true;
    eula = true;
    openFirewall = true;

    servers = {
      vanila_1 = {
        enable = true;
        jvmOpts = "-Xmx4G -Xms2G";
        # Specify the custom minecraft server package
        package = pkgs.vanillaServers.vanilla;
        serverProperties = {
          server-port = 2000;
          motd = "Ben's server";
          difficutly = "hard";
          gamemode = "survival";
        };
        files."ops.json".value = builtins.fromJSON (builtins.readFile ./vanila_1/ops.json);
      };
    };
  };
}
