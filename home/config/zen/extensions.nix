{
  pkgs,
  ...
}:

{
  programs.zen-browser.profiles.default.extensions.packages = with pkgs.firefoxAddons; [
    clearurls
    darkreader
    dearrow
    enhancer-for-youtube
    ghost-downloader-browser
    iina-open-in-mpv
    libredirect
    localcdn-fork-of-decentraleyes
    multi-account-containers
    passff
    sponsorblock
    ublock-origin
    vimium-ff
    youtube-recommended-videos
  ];

  programs.zen-browser.nativeMessagingHosts = with pkgs; [
    passff-host
    open-in-mpv
  ];
}
