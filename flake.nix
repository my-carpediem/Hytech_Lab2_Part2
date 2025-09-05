{
  description = "A Nix flake for the lab2_part3";

  inputs = {
    nixpkgs.url = "github:nixOS/nixpkgs/nixpkgs-unstable";
    hellolib.url = "github:my-carpediem/Hytech_Lab2_Hellolib";
  };

  outputs = { self, nixpkgs, hellolib }:
    let
      helloapp_overlay = final: prev: rec {
        helloapp = final.callPackage ./default.nix {};
      };

       my_overlays = [hellolib.overlays.default helloapp_overlay];

      pkgs = import nixpkgs {
        system = "aarch64-darwin";
        overlays = [ self.overlays.default ];
      };
    in {
      packages.aarch64-darwin.default = pkgs.helloapp;
      overlays.default = nixpkgs.lib.composeManyExtensions my_overlays;
    };
}
