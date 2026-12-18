{
  lib,
  pkgs,
  ...
}: {
  programs.helix = {
    enable = true;

    settings = {
      theme = "tokyonight";

      editor = {
        line-number = "relative";
        mouse = true;
        auto-save = true;
        bufferline = "multiple";
        color-modes = true;
        auto-pairs = true;
        scrolloff = 8;
        cursorline = true;

        end-of-line-diagnostics = "hint";
        inline-diagnostics = {
          cursor-line = "warning";
          other-lines = "info";
        };

        file-picker.hidden = false;

        lsp = {
          display-messages = true;
          display-inlay-hints = true;
          display-signature-help-docs = true;
        };
      };
    };

    languages = {
      language-server = {
        hyprls = {
          command = lib.getExe pkgs.hyprls;
        };

        fish-lsp = {
          command = lib.getExe pkgs.fish-lsp;
        };

        bash-language-server = {
          command = lib.getExe pkgs.bash-language-server;
        };

        vscode-json-language-server = {
          command = lib.getExe pkgs.vscode-json-languageserver;
        };

        taplo = {
          command = lib.getExe pkgs.taplo;
          args = ["lsp" "stdio"];
        };

        yaml-language-server = {
          command = lib.getExe pkgs.yaml-language-server;
        };

        systemd-lsp = {
          command = lib.getExe pkgs.systemd-lsp;
        };

        lua-language-server = {
          command = lib.getExe pkgs.lua-language-server;
        };

        markdown-oxide = {
          command = lib.getExe pkgs.markdown-oxide;
        };

        superhtml = {
          command = lib.getExe pkgs.superhtml;
        };

        vscode-css-language-server = {
          command = lib.getExe pkgs.vscode-css-languageserver;
        };

        typescript-language-server = {
          command = lib.getExe pkgs.typescript-language-server;
          args = ["--stdio"];
        };

        svelte-language-server = {
          command = lib.getExe pkgs.svelte-language-server;
        };

        # Java
        jdtls = {
          command = lib.getExe pkgs.jdt-language-server;
        };

        # Python
        pyright = {
          command = lib.getExe' pkgs.pyright "pyright-langserver";
          args = ["--stdio"];
        };

        ruff = {
          command = lib.getExe pkgs.ruff;
          args = ["server"];
        };

        # C / C++
        clangd = {
          command = lib.getExe' pkgs.clang-tools "clangd";
          args = [
            "--background-index"
            "--clang-tidy"
          ];
        };

        # Assembly
        asm-lsp = {
          command = lib.getExe pkgs.asm-lsp;
        };

        # LaTeX
        texlab = {
          command = lib.getExe pkgs.texlab;
        };

        # Rust
        rust-analyzer = {
          command = lib.getExe pkgs.rust-analyzer;
        };

        neocmakelsp = {
          command = lib.getExe pkgs.neocmakelsp;
        };
      };

      language = [
        # Java
        {
          name = "java";
          scope = "source.java";
          file-types = ["java"];
          roots = [
            "pom.xml"
            "build.gradle"
            "build.gradle.kts"
            "settings.gradle"
            "settings.gradle.kts"
          ];
          auto-format = true;
          language-servers = ["jdtls"];
          formatter = {
            command = lib.getExe pkgs.google-java-format;
            args = ["-"];
          };
        }

        # C
        {
          name = "c";
          scope = "source.c";
          file-types = ["c" "h"];
          auto-format = true;
          language-servers = ["clangd"];
          formatter = {
            command = lib.getExe' pkgs.clang-tools "clang-format";
          };
        }

        # C++
        {
          name = "cpp";
          scope = "source.cpp";
          file-types = [
            "cpp"
            "hpp"
            "cc"
            "cxx"
            "c++"
            "hh"
            "hxx"
          ];
          auto-format = true;
          language-servers = ["clangd"];
          formatter = {
            command = lib.getExe' pkgs.clang-tools "clang-format";
          };
        }

        # Python
        {
          name = "python";
          scope = "source.python";
          file-types = ["py" "pyi" "pyw"];
          roots = [
            "pyproject.toml"
            "setup.py"
            "setup.cfg"
            "requirements.txt"
            "Pipfile"
          ];
          auto-format = true;
          language-servers = [
            "pyright"
            "ruff"
          ];
          formatter = {
            command = lib.getExe pkgs.ruff;
            args = ["format" "-"];
          };
        }

        # Rust
        {
          name = "rust";
          scope = "source.rust";
          file-types = ["rs"];
          roots = ["Cargo.toml" "Cargo.lock"];
          shebangs = ["rust-script" "cargo"];
          auto-format = true;
          language-servers = ["rust-analyzer"];
          formatter = {
            command = lib.getExe pkgs.rustfmt;
          };
        }

        # Assembly
        {
          name = "assembly";
          scope = "source.asm";
          file-types = ["s" "S" "asm" "nasm"];
          language-servers = ["asm-lsp"];
        }

        # LaTeX
        {
          name = "latex";
          scope = "source.tex";
          file-types = [
            "tex"
            "sty"
            "cls"
            "bib"
          ];
          roots = [
            "latexmkrc"
            "latexmkrc.lua"
            "texlabroot"
          ];
          language-servers = ["texlab"];
        }

        # Typst
        {
          name = "typst";
          scope = "source.typst";
          file-types = ["typ"];
          auto-format = true;
          language-servers = ["tinymist"];
          formatter.command = lib.getExe pkgs.typstyle;
        }

        # Nix
        {
          name = "nix";
          scope = "source.nix";
          file-types = ["nix"];
          auto-format = true;
          language-servers = ["nixd"];
          formatter.command = lib.getExe pkgs.alejandra;
        }

        # Hyprland
        {
          name = "hyprlang";
          scope = "source.hyprlang";
          roots = ["hyprland.conf"];
          file-types = ["conf"];
          comment-token = "#";
          auto-format = true;
          language-servers = ["hyprls"];
        }

        # Haskell
        {
          name = "haskell";
          scope = "source.haskell";
          file-types = ["hs"];
          auto-format = true;
          language-servers = ["haskell-language-server-wrapper"];
          formatter.command = lib.getExe (
            pkgs.haskell.lib.justStaticExecutables
            pkgs.haskellPackages.fourmolu
          );
        }

        # Fish
        {
          name = "fish";
          scope = "source.fish";
          file-types = ["fish"];
          auto-format = true;
          language-servers = ["fish-lsp"];
        }

        # Bash
        {
          name = "bash";
          scope = "source.bash";
          file-types = ["sh" "bash"];
          auto-format = true;
          language-servers = ["bash-language-server"];
          formatter.command = lib.getExe pkgs.shfmt;
        }

        # JSON
        {
          name = "json";
          scope = "source.json";
          file-types = ["json"];
          auto-format = true;
          language-servers = ["vscode-json-language-server"];
          formatter.command = lib.getExe pkgs.prettierd;
        }

        # TOML
        {
          name = "toml";
          scope = "source.toml";
          file-types = ["toml"];
          auto-format = true;
          language-servers = ["taplo"];
          formatter = {
            command = lib.getExe pkgs.taplo;
            args = ["fmt" "-"];
          };
        }

        # YAML
        {
          name = "yaml";
          scope = "source.yaml";
          file-types = ["yaml" "yml"];
          auto-format = true;
          language-servers = ["yaml-language-server"];
          formatter.command = lib.getExe pkgs.prettierd;
        }

        # Systemd
        {
          name = "systemd";
          scope = "source.ini";
          file-types = ["service" "socket" "timer" "target"];
          auto-format = true;
          language-servers = ["systemd-lsp"];
        }

        # Lua
        {
          name = "lua";
          scope = "source.lua";
          file-types = ["lua"];
          auto-format = true;
          language-servers = ["lua-language-server"];
          formatter.command = lib.getExe pkgs.stylua;
        }

        # Markdown
        {
          name = "markdown";
          scope = "source.markdown";
          file-types = ["md" "markdown"];
          auto-format = true;
          language-servers = ["markdown-oxide"];
          formatter.command = lib.getExe pkgs.prettierd;
        }

        # HTML
        {
          name = "html";
          scope = "source.html";
          file-types = ["html" "htm"];
          auto-format = true;
          language-servers = ["superhtml"];
        }

        # CSS
        {
          name = "css";
          scope = "source.css";
          file-types = ["css" "scss" "sass"];
          auto-format = true;
          language-servers = ["vscode-css-language-server"];
        }

        # JavaScript
        {
          name = "javascript";
          scope = "source.js";
          file-types = [
            "js"
            "mjs"
            "cjs"
            "rules"
            "es6"
            "pac"
            "gs"
          ];
          shebangs = ["node"];
          roots = ["package.json" "jsconfig.json"];
          auto-format = true;
          language-servers = ["typescript-language-server"];
        }

        # JSX
        {
          name = "jsx";
          scope = "source.jsx";
          language-id = "javascriptreact";
          file-types = ["jsx"];
          roots = ["package.json" "jsconfig.json"];
          language-servers = ["typescript-language-server"];
        }

        # TypeScript
        {
          name = "typescript";
          scope = "source.ts";
          file-types = ["ts" "tsx" "mts" "cts"];
          auto-format = true;
          language-servers = ["typescript-language-server"];
        }

        # TSX
        {
          name = "tsx";
          scope = "source.tsx";
          language-id = "typescriptreact";
          file-types = ["tsx"];
          roots = ["package.json" "jsconfig.json"];
          language-servers = ["typescript-language-server"];
        }

        # Svelte
        {
          name = "svelte";
          scope = "source.svelte";
          file-types = ["svelte"];
          auto-format = true;
          language-servers = ["svelte-language-server"];
        }

        # CMake
        {
          name = "cmake";
          scope = "source.cmake";
          file-types = ["cmake" "CMakeLists.txt"];
          auto-format = true;
          language-servers = ["neocmakelsp"];
        }
      ];
    };
  };
}
