{
  lib,
  buildHomeAssistantComponent,
}:
let
  manifest = lib.importJSON ../custom_components/shelly_advanced/manifest.json;
in
buildHomeAssistantComponent {
  owner = "pschmitt";
  domain = "shelly_advanced";
  inherit (manifest) version;

  src = lib.fileset.toSource {
    root = ../.;
    fileset = ../custom_components;
  };

  meta = {
    description = "Home Assistant custom component: Shelly Advanced";
    homepage = "https://github.com/pschmitt/homeassistant-shelly-advanced";
    changelog = "https://github.com/pschmitt/homeassistant-shelly-advanced/releases";
    platforms = lib.platforms.linux;
  };
}
