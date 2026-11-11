{ pkgs, ... }: {
  home.programs.mpv = {
    enable = true;

    config = {
      osc = false;
      hwdec = "auto";
      keep-open = true;
      save-position-on-quit = true;

      autofit-larger = "90%x90%";
      cursor-autohide = 1000;

      volume-max = 150;
      sub-auto = "fuzzy";
    };

    scripts = with pkgs.mpvScripts; [
      modernz
      thumbfast
    ];
  };
}
