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
      "WebAppInstallForceList" = [
        {
          "custom_name" = "YouTube";
          "create_desktop_shortcut" = true;
          "default_launch_container" = "window";
          "url" = "https://youtube.com";
        }
      ];
    };
  };

  # TODO: Manage extension settings.
}
