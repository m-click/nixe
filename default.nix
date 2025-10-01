# SPDX-FileCopyrightText: © 2025 m-click.aero GmbH <https://m-click.aero>
# SPDX-License-Identifier: Apache-2.0

let
  pkgs =
    import
      (builtins.fetchTarball {
        # https://github.com/NixOS/nixpkgs/tree/nixos-25.05
        url = "https://github.com/NixOS/nixpkgs/archive/4e7667a90c167f7a81d906e5a75cba4ad8bee620.tar.gz";
        sha256 = "sha256:1spjsasb7krm1063sxy93mjv0jq09kdqh3s7xq479nzr4dym4zac";
      })
      {
        config = { };
        overlays = [ ];
      };
in

let
  lib = pkgs.lib;
in

let
  getanix = pkgs.callPackage (builtins.fetchTarball {
    # https://github.com/m-click/getanix/tree/main
    url = "https://github.com/m-click/getanix/archive/11be745e2e877636617f6a8dca65ac1be664feed.tar.gz";
    sha256 = "sha256:0xaqdxpx05ndc9hk3w3dd66gyqrp7b62q7bjan3j3bzdbs22jvma";
  }) { };
in

getanix.sandbox.packChNixRootEnv {
  name = "nixe.tgz";
  outputHash = "sha256-M9uJ2+BsCWnqLYHVe7RmxtO/zsFAxsslfHIYMkr8gUE=";
}
