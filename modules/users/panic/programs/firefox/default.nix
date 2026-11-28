{
  pkgs,
  ...
}:

{
  programs.firefox = {
    enable = true;
    package = pkgs.librewolf.override {
      hasMozSystemDirPatch = true;
    };

    preferences = {
      "browser.translations.enable" = false;
      "middlemouse.paste" = false;
      "media.eme.enabled" = true;
      "sidebar.verticalTabs" = true;
    };
  };
}
