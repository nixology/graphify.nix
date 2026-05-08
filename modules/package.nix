{ inputs, ... }:
{
  perSystem =
    { lib, pkgs, ... }:
    let
      pkgsWithBroken = import pkgs.path {
        inherit (pkgs.stdenv.buildPlatform) system;
        config = {
          allowBroken = true;
        };
        overlays = [
          (final: prev: {
            python312 = prev.python312.override {
              packageOverrides = _self: super: {
                geoip2 = super.geoip2.overrideAttrs (_oldAttrs: {
                  doCheck = false;
                  doInstallCheck = false;
                });
                opentelemetry-instrumentation-requests =
                  super.opentelemetry-instrumentation-requests.overrideAttrs
                    (_oldAttrs: {
                      doCheck = false;
                      doInstallCheck = false;
                    });
                scipy = super.scipy.overrideAttrs (_oldAttrs: {
                  doCheck = false;
                  doInstallCheck = false;
                });
                pyarrow = super.pyarrow.overrideAttrs (_oldAttrs: {
                  doCheck = false;
                  doInstallCheck = false;
                });
                hyppo = super.hyppo.overrideAttrs (_oldAttrs: {
                  doCheck = false;
                  doInstallCheck = false;
                });
                pot = super.pot.overrideAttrs (_oldAttrs: {
                  doCheck = false;
                  doInstallCheck = false;
                });
                twisted = super.twisted.overrideAttrs (_oldAttrs: {
                  doCheck = false;
                  doInstallCheck = false;
                });
                gensim = super.gensim.overrideAttrs (_oldAttrs: {
                  doCheck = false;
                  doInstallCheck = false;
                });
              };
            };
            python312Packages = final.python312.pkgs;
          })
        ];
      };
      pyPackages = pkgsWithBroken.python312Packages;
    in
    with pkgsWithBroken;
    with pyPackages;
    {
      packages.default = buildPythonPackage {
        pname = "graphify";
        version = "0.7.10";

        pyproject = true;

        src = inputs.graphify;

        build-system = [
          setuptools
        ];

        dependencies =
          with tree-sitter-grammars;
          [
            tree-sitter-python
            tree-sitter-go
            tree-sitter-rust
            tree-sitter-java
            tree-sitter-groovy
            tree-sitter-c
            tree-sitter-cpp
            tree-sitter-ruby
            tree-sitter-c-sharp
            tree-sitter-kotlin
            tree-sitter-scala
            tree-sitter-php
            tree-sitter-swift
            tree-sitter-lua
            tree-sitter-zig
            tree-sitter-powershell
            tree-sitter-elixir
            tree-sitter-julia
            tree-sitter-verilog
            tree-sitter-fortran
            (buildPythonPackage rec {
              pname = "tree-sitter-objc";
              version = "3.0.2";
              pyproject = true;
              src = fetchPypi {
                pname = "tree_sitter_objc";
                inherit version;
                hash = "sha256-rFWu/opPPqbx2iouBTcqTzcQAAGTTjaoHg+WxMYlKAk=";
              };
              build-system = [ setuptools ];
              propagatedBuildInputs = [ tree-sitter ];
            })
            (buildPythonPackage rec {
              pname = "tree-sitter-javascript";
              version = "0.25.0";
              pyproject = true;
              src = fetchPypi {
                pname = "tree_sitter_javascript";
                inherit version;
                hash = "sha256-MptUFIdPBYipjxwpHxsoE4KGYXqpB3Rv/lWt/c+WPzg=";
              };
              build-system = [ setuptools ];
              propagatedBuildInputs = [ tree-sitter ];
            })
            (buildPythonPackage rec {
              pname = "tree-sitter-typescript";
              version = "0.23.2";
              format = "wheel";
              src = fetchPypi rec {
                pname = "tree_sitter_typescript";
                inherit version;
                inherit format;
                hash = "sha256-x8wbD/XZG6yGOw44sVeNVQXnGBVsnbV3yLrqJVf2beg=";
                abi = "abi3";
                dist = python;
                platform = "macosx_11_0_arm64";
                python = "cp39";
              };
              dontStrip = true;
              doCheck = false;
            })
          ]
          ++ [
            tree-sitter
            networkx
            datasketch
            rapidfuzz
          ]
          ++ lib.optionals (mcp != null) [ mcp ]
          ++ lib.optionals (neo4j != null) [ neo4j ]
          ++ lib.optionals (pypdf != null) [
            pypdf
            markdownify
          ]
          ++ lib.optionals (watchdog != null) [ watchdog ]
          ++ lib.optionals (graspologic != null) [ graspologic ]
          ++ lib.optionals (python-docx != null) [
            python-docx
            openpyxl
          ]
          ++ lib.optionals (faster-whisper != null) [ faster-whisper ]
          ++ lib.optionals (yt-dlp != null) [ yt-dlp ]
          ++ lib.optionals (matplotlib != null) [ matplotlib ]
          ++ lib.optionals (openai != null) [
            openai
            tiktoken
          ]
          ++ lib.optionals (boto3 != null) [ boto3 ];

        pythonImportsCheck = [
          "graphify"
        ];

        meta = {
          description = "AI coding assistant skill — turn any folder of code, docs, papers, images, or videos into a queryable knowledge graph";
          homepage = "https://github.com/safishamsi/graphify";
          license = lib.licenses.mit;
          maintainers = [ ];
          platforms = lib.platforms.linux ++ lib.platforms.darwin;
        };
      };
    };
}
