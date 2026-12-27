{
  config,
  k8s,
  lib,
  pkgs,
  ...
}@args:

let
  helpers = import ./lib.nix args;
in
lib.mkIf (config.cluster.isBootstrap && config.cluster.services.media) (
  helpers.mkArrRelease {
    name = "prowlarr";
    imageRepo = "lscr.io/linuxserver/prowlarr";
    imageTag = "3.2.1";
    port = 9696;
    configPvc = "prowlarr-config";
    apiKeySecret = "prowlarr-api-key";
    withSharedData = false;
    widgetType = "prowlarr";
    dashboard = {
      title = "Prowlarr";
      icon = "sh-prowlarr";
      subtitle = "Indexers";
      sort = 70;
    };
  }
)
