{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    (chromium.override {
      enableWideVine = true; # Enables DRM
    })

    # Web Apps:
    (makeDesktopItem {
      name = "youtube";
      desktopName = "YouTube";
      icon = ./icons/youtube.svg;
      categories = [ "AudioVideo" ];
      exec = "chromium --app=https://www.youtube.com/";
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
