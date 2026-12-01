{ upkgs, ... }:
{
  environment.systemPackages = [ upkgs.antigravity-cli ];
}
