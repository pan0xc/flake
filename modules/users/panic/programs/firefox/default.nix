{
  pkgs,
  ...
}:

{
  programs.firefox = {
    enable = true;
    package = pkgs.librewolf.override {
      hasMozSystemDirPatch = true;

      extraPolicies = {
        Preferences = {
          "browser.translations.enable" = {
            Value = false;
            Status = "locked";
          };

          "middlemouse.paste" = {
            Value = false;
            Status = "locked";
          };

          "media.eme.enabled" = {
            Value = true;
            Status = "locked";
          };

          "sidebar.verticalTabs" = {
            Value = true;
            Status = "locked";
          };

          "privacy.resistFingerprinting" = {
            Value = false;
            Status = "locked";
          };

          "privacy.fingerprintingProtection" = {
            Value = true;
            Status = "locked";
          };

          "privacy.fingerprintingProtection.overrides" = {
            Value = "+AllTargets,-CSSPrefersColorScheme,-UseStandinsForNativeColors";
            Status = "locked";
          };
        };
      };
    };
  };
}
