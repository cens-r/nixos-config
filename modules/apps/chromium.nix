{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    (chromium.override {
      enableWideVine = true; # Enables DRM
    })
  ];

  programs.chromium = {
    enable = true;
    extensions = [
      "nngceckbapebfimnlniiiahkandclblb" # Bitwarden
      "ddkjiahejlhfcafbddmgiahcphecmpfh" # uBlock Origin Lite
      "hfjbmagddngcpeloejdejnfgbamkjaeg" # Vimium C
    ];
    extraOptsRecommended = {
      "ShowHomeButton" = false;
      "RestoreOnStartup" = 5; # Open to New Tab
    };
  };

  # TODO: Manage extension settings.
}
