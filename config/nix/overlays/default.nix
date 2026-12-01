{
  goproxy ? "",
}:
final: prev: {
  tpack = prev.callPackage ./tpack { inherit goproxy; };
  terraform = prev.callPackage ./terraform {
    inherit goproxy;
    terraform = prev.terraform;
  };
}
