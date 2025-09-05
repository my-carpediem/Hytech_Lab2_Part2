{
  description = "lab2_part1";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:

  let
    hellolib_overlay = final: prev: rec {
      hellolib = final.callPackage ./hellolib.nix { };
      hello_overlay = final.callPackage ./default.nix { inherit hellolib; };
    };

    my_overlays = [ hellolib_overlay ];

    pkgs = import nixpkgs {
      system = "aarch64-darwin";
      overlays = [ self.overlays.default ];
    };
  in {
    packages.aarch64-darwin.default = pkgs.hello_overlay;
    overlays.default = nixpkgs.lib.composeManyExtensions my_overlays;
  };
}
