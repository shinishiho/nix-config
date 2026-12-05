{
  inputs,
  lib,
  pkgs,
  ...
}:

let
  credentialDirectories = [
    "~/.password-store"
  ];
  credentialFiles = [
    "~/.codex/auth.json"
    "~/.claude/.credentials.json"
    "~/.local/share/opencode/auth.json"
  ];
  statusline = pkgs.writeShellApplication {
    name = "claude-statusline";
    runtimeInputs = [
      pkgs.jq
      pkgs.git
    ];
    text = builtins.readFile ./claude-statusline.sh;
  };
in
{
  programs.claude-code = {
    enable = true;
    package = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.claude-code;
    enableMcpIntegration = true;
    mutableSettings = true;
    settings = {
      statusLine = {
        type = "command";
        command = lib.getExe statusline;
        refreshInterval = 60;
      };
      permissions = {
        defaultMode = "auto";
        ask = [
          "Read(**/.env)"
          "Read(**/.env.*)"
        ];
        deny =
          map (path: "Read(${path}/**)") credentialDirectories ++ map (path: "Read(${path})") credentialFiles;
      };
    };
  };

  home.packages = lib.optionals pkgs.stdenv.hostPlatform.isLinux [
    pkgs.bubblewrap
    pkgs.socat
  ];

  home.persistence."/persistent".directories = [
    ".claude"
  ];
}
