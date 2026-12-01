{ pkgs ? import <nixpkgs> {} }:

let
  pythonWithTk = pkgs.python312.buildEnv.override {
    extraLibs = with pkgs.python312Packages; [
      tkinter
    ];
    ignoreCollisions = true;
  };
in
pkgs.mkShell {
  packages = with pkgs; [
    stdenv.cc.cc.lib
    libGL
    SDL2
    SDL2_image
    SDL2_mixer
    SDL2_ttf
    zlib

    pythonWithTk
    tcl
    tk
  ];

  LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [
    pkgs.stdenv.cc.cc.lib
    pkgs.libGL
    pkgs.SDL2
    pkgs.SDL2_image
    pkgs.SDL2_mixer
    pkgs.SDL2_ttf
    pkgs.zlib
  ] + ":/run/opengl-driver/lib";

  shellHook = ''
    export TCL_LIBRARY="${pkgs.tcl}/lib/tcl${pkgs.tcl.version}"
    export TK_LIBRARY="${pkgs.tk}/lib/tk${pkgs.tk.version}"
  '';
}
