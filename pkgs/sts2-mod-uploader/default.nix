{
  buildDotnetModule,
  unzip,
  dotnetCorePackages,
  fetchFromGitHub,
}:

buildDotnetModule rec {
  pname = "sts2-mod-uploader";
  version = "0.2.0";

  src = fetchFromGitHub {
    owner = "megacrit";
    repo = "sts2-mod-uploader";
    rev = "v${version}";
    hash = "sha256-ROEKhg4jXbDuxzGUCbQs/3e2SBCZBJolsU7Y5FsCU0s=";
  };

  postPatch = ''
    substituteInPlace ModUploader.csproj --replace-fail 'net8.0' 'net9.0'
  '';
  postFixup = ''
    mv "$out/bin/ModUploader" "$out/bin/sts2-mod-uploader"
  '';
  dotnetFlags = [ "-p:PublishSingleFile=false" ];
  dotnetRestoreFlags = [
    "--source"
    "./steam"
  ];
  executables = [ "ModUploader" ];
  nativeBuildInputs = [ unzip ];
  nugetDeps = ./deps.json;
  dotnet-sdk = dotnetCorePackages.sdk_9_0;
  dotnet-runtime = dotnetCorePackages.runtime_9_0;

}
