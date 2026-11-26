{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs =
    {
      self,
      nixpkgs,
      ...
    }:
    let
      systems = [
        "x86_64-linux"
      ];

      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          signoz-mcp-server = pkgs.callPackage ./pkgs/signoz { };
          sts2-mod-uploader = pkgs.callPackage ./pkgs/sts2-mod-uploader { };

        }
      );

      apps = forAllSystems (system: {
        signoz-mcp-server = {
          type = "app";
          program = "${self.packages.${system}.signoz-mcp-server}/bin/signoz-mcp-server";
        };
        sts2-mod-uploader = {
          type = "app";
          program = "${self.packages.${system}.sts2-mod-uploader}/bin/ModUploader";
        };
      });
    };
}
