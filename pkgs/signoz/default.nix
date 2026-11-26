{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:

buildGoModule rec {
  pname = "signoz-mcp-server";
  version = "1.0.0";

  src = fetchFromGitHub {
    owner = "SigNoz";
    repo = "signoz-mcp-server";
    rev = "v${version}";
    hash = "sha256-DHRivbMR8lPlkFRgrkPGklhlSJNRZ+bNzKfyhgSJbjA=";
  };

  vendorHash = "sha256-EH8vRSGSyNLyXQWJ4SVDVCURm53rhABPPSfL4SxfL5A=";

  subPackages = [ "cmd/server" ];
  ldflags = [
    "-s"
    "-w"
    "-X github.com/SigNoz/signoz-mcp-server/pkg/version.Version=v${version}"
  ];

  postInstall = ''
    mv "$out/bin/server" "$out/bin/signoz-mcp-server"
  '';

  meta = {
    description = "MCP server for SigNoz";
    homepage = "https://github.com/SigNoz/signoz-mcp-server";
    license = lib.licenses.asl20;
    mainProgram = "signoz-mcp-server";
    platforms = lib.platforms.linux;
  };
}
