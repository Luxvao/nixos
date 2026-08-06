{ ... }:

{
  environment.etc."libinput/local-overrides.quirks".text = ''
      [pulsar X2 V2]
      MatchName=pulsar X2 V2
      ModelBouncingKeys=1
    '';
}
