# `goproxy` is only used to fetch the modules; the vendored result is verified
# against `go.sum`, so the `vendorHash` below is the same one nixpkgs uses. See
# ../terraform/default.nix for why the export has to happen from `preBuild`.
{
  lib,
  buildGoModule,
  fetchFromGitHub,
  goproxy ? "",
}:

buildGoModule rec {
  pname = "tpack";
  version = "1.0.0";

  src = fetchFromGitHub {
    owner = "tmuxpack";
    repo = "tpack";
    rev = "v${version}";
    hash = "sha256-WxOOrtTSH4F1j6SD+ShIULitaFtt3G7mIjpmHZ2pOPM=";
  };

  vendorHash = "sha256-83WSoE/jjwP8goeZe2iElAV0inLpKZQIGvvq9ef0gZI=";

  preBuild = lib.optionalString (goproxy != "") ''
    if [ -z "''${GOPROXY-}" ]; then
      export GOPROXY=${lib.escapeShellArg goproxy}
    fi
  '';

  # The main package is in cmd/tpack
  subPackages = [ "cmd/tpack" ];

  ldflags = [
    "-s"
    "-w"
    "-X main.version=${version}"
  ];

  meta = with lib; {
    description = "A drop-in replacement for tmux-plugin-manager (tpm) with a TUI. Written in Go";
    homepage = "https://github.com/tmuxpack/tpack";
    license = licenses.mit;
    maintainers = [ ];
    mainProgram = "tpack";
  };
}
