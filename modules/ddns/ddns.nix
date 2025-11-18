{
  modulesPath,
  lib,
  pkgs,
  inputs,
  ...
} @ args:
{
  environment.etc = {
    "/duckdns/duckdns.sh" = {
      source = ./duckdns.sh;
      mode = "0755";
    };
  };

  services.cron = {
    enable = true;
    systemCronJobs = [
      "*/5 * * * * /etc/duckdns/duckdns.sh >/dev/null 2>&1"
    ];
  };
}
