{
  programs.iamb = {
    enable = true;
    settings = {
      default_profile = "iamw-synapse";
      settings.username_display = "displayname";
      sort.rooms = ["favorite" "unread" "recent" "name"];
      profiles.iamw-synapse = {
        user_id = "@w:iamw-m1mini.cuscus-typhon.ts.net";
        url = "https://iamw-m1mini.cuscus-typhon.ts.net:8443";
      };
    };
  };
}
