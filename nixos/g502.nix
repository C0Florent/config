{ mypkgs, ... }:

{
  environment.systemPackages = [ mypkgs.g502-hub ];

  services.udev.packages = [ mypkgs.g502-hub ];
}
