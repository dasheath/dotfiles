{ pkgs, ... }:

let
  bruno-wrapped = pkgs.symlinkJoin {
    name = "bruno-wrapped";
    paths = [ pkgs.bruno ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/bruno \
        --add-flags "--no-sandbox --disable-gpu --ozone-platform=x11 --use-gl=angle --use-angle=swiftshader"
    '';
  };
in
{
  home.packages = [ bruno-wrapped ];
}
