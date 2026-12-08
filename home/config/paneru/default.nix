{
  inputs,
  lib,
  pkgs,
  ...
}:

let
  inherit ((lib.importTOML "${inputs.paneru}/Cargo.toml").package) version;

  # Get hash from https://formulae.brew.sh/api/formula/paneru.json
  sha256 = "e8fced2d1cb2d862b2334ed5cd962329d9aa68a54063b8a63c549d15807c6d1d";
  bottle = pkgs.fetchurl {
    name = "paneru-bottle.tar.gz";
    url = "https://ghcr.io/v2/homebrew/core/paneru/blobs/sha256:${sha256}";
    inherit sha256;
    curlOptsList = [
      "--header"
      "Authorization: Bearer QQ==" # ghcr's public anonymous token
    ];
  };
in
{
  imports = [
    inputs.paneru.homeModules.paneru

    ./options.nix
    ./decorations.nix
    ./bindings.nix
    ./windows.nix
  ];

  services.paneru = {
    enable = true;
    # The module calls package.override { enableLua, lua }; a prebuilt binary ignores both.
    package = lib.makeOverridable (
      _:
      pkgs.runCommandLocal "paneru-${version}" { meta.mainProgram = "paneru"; } ''
        tar -xzf ${bottle}
        install -Dm755 paneru/${version}/bin/paneru $out/bin/paneru
      ''
    ) { };
  };
}
