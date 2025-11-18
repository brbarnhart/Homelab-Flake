{
  modulesPath,
  lib,
  pkgs,
  inputs,
  ...
} @ args:
{
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  users.users = {
    root = {
      hashedPassword = "$6$D6Xl6U/ojcbf4PTQ$8X5iC7RVEthFLnbt4ByTHJgVXMY.lSb1qiz5U3ZiUhnKbHCL9JJdoqlSKEYj7iZOTFBcDWhBXrdi7gR34uJBz.";
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJVati37PSP06G/ZErKuK8Bv3qVq1WzQ2QwG3anbIKft brbarnhart99@gmail.com"
      ];
    };
  };
}
