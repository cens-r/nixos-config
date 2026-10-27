{ pkgs, ... }: {
  environment.systemPackages = [
    (pkgs.nemo-with-extensions.override {
      extensions = with pkgs; [ nemo-preview ];
    })
  ];
}
