{ pkgs, ... }: let
   seanime = pkgs.writeShellScript "seanime-launcher" ''
    ${pkgs.nix}/bin/nix run github:Rishabh5321/custom-packages-flake#seanime &

    until ${pkgs.curl}/bin/curl -fsS http://127.0.0.1:43211 >/dev/null; do
      sleep 1
    done

    ${pkgs.chromium}/bin/chromium --app=http://127.0.0.1:43211
  '';
in {
  environment.systemPackages = with pkgs; [
    (makeDesktopItem {
      name = "seanime";
      desktopName = "Seanime";
      categories = [ "AudioVideo" ];
      exec = "${seanime}";
      terminal = false;
    })
  ];
}
