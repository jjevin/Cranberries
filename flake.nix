{
  description = "Minimal R package dev shell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };

        # Optional: build from CRAN source tarball if not in nixpkgs
          propagatedBuildInputs = with pkgs.rPackages; [
            cffr
            cli
            codemetar
            devtools
            gert
            gh
            gtools
            renv
            rmarkdown
            rstudioapi
            stringr
            usethis
            xfun
          ];

        rPkgs = with pkgs.rPackages; [
          # core package development & testing
          devtools
          usethis
          roxygen2
          testthat
          knitr
          rmarkdown

          # editor / LSP support
          languageserver
        ];

        rEnv = pkgs.rWrapper.override { packages = rPkgs; };
        radianEnv = pkgs.radianWrapper.override { packages = rPkgs; };
      in
      {
        devShells.default = pkgs.mkShell {
          name = "r-pkg-poc-dev";

          buildInputs = [
            rEnv
            radianEnv
            pkgs.quarto
            pkgs.pandoc
            pkgs.gnumake

            # baseline native libraries for compiling R/CRAN packages
            pkgs.zlib
            pkgs.curl
            pkgs.openssl
            pkgs.libxml2
          ];
        };
      });
}
