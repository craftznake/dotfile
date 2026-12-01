{
  lib,
  terraform,
  goproxy ? "",
  vendorHash ? "sha256-slRvi1h5pEtu9EZxb1YoI8GzwXGHThlEJ0UCMSS1778=",
}:
if goproxy == "" then
  terraform
else
  terraform.overrideAttrs (old: {
    inherit vendorHash;

    preBuild = (old.preBuild or "") + ''
      if [ -z "''${GOPROXY-}" ]; then
        export GOPROXY=${lib.escapeShellArg goproxy}
        # Add `export GOSUMDB=off` here if the proxy does not also serve
        # sum.golang.org for checksum verification.
      fi
    '';
  })
