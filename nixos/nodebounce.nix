{
  environment.etc."libinput/local-overrides.quirks".text = ''
    [nodebounce]
    MatchUdevType=mouse
    ModelBouncingKeys=1
  '';
}
