{
  description = "Google Antigravity - Next-generation agentic IDE (Nix package)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    nixpkgs,
    flake-utils,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
      in {
        packages = {
          default = pkgs.callPackage ./pkgs/google-antigravity2.nix {};
          google-antigravity = pkgs.callPackage ./pkgs/google-antigravity2.nix {};
          google-antigravity-no-fhs = pkgs.callPackage ./pkgs/google-antigravity2.nix {useFHS = false;};
          # Alias matching Google's own "Antigravity 2.0 Desktop app" branding: the
          # same derivation as google-antigravity/default, discoverable by name.
          google-antigravity-desktop = pkgs.callPackage ./pkgs/google-antigravity2.nix {};
          google-antigravity-desktop-no-fhs = pkgs.callPackage ./pkgs/google-antigravity2.nix {useFHS = false;};
          google-antigravity-ide = pkgs.callPackage ./pkgs/google-antigravity-ide.nix {};
          google-antigravity-ide-no-fhs = pkgs.callPackage ./pkgs/google-antigravity-ide.nix {useFHS = false;};
          google-antigravity-ide-with-cli = pkgs.callPackage ./pkgs/google-antigravity-ide-with-cli.nix {};
          google-antigravity-ide-with-cli-no-fhs = pkgs.callPackage ./pkgs/google-antigravity-ide-with-cli.nix {useFHS = false;};
          google-antigravity-cli = pkgs.callPackage ./pkgs/cli.nix {};
          google-antigravity-sdk = pkgs.python3Packages.callPackage ./pkgs/sdk.nix {};
        };

        # Development shell for working on this flake
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            nix
            git
            curl
            jq
            gh
            nodejs_20
          ];

          shellHook = ''
            echo "Antigravity development environment"
            echo "Available commands:"
            echo "  ./scripts/check-version.sh  - Check current vs latest version"
            echo "  ./scripts/update-version.sh - Update to latest version"
            echo ""
            echo "Note: browser-based apps use the system-installed browser when present, else the packaged browserPkg"
          '';
        };
      }
    )
    // {
      # Overlay for easy integration into NixOS configurations
      overlays.default = final: prev: {
        google-antigravity = final.callPackage ./pkgs/google-antigravity2.nix {};
        google-antigravity-no-fhs = final.callPackage ./pkgs/google-antigravity2.nix {useFHS = false;};
        google-antigravity-desktop = final.callPackage ./pkgs/google-antigravity2.nix {};
        google-antigravity-desktop-no-fhs = final.callPackage ./pkgs/google-antigravity2.nix {useFHS = false;};
        google-antigravity-ide = final.callPackage ./pkgs/google-antigravity-ide.nix {};
        google-antigravity-ide-no-fhs = final.callPackage ./pkgs/google-antigravity-ide.nix {useFHS = false;};
        google-antigravity-ide-with-cli = final.callPackage ./pkgs/google-antigravity-ide-with-cli.nix {};
        google-antigravity-ide-with-cli-no-fhs = final.callPackage ./pkgs/google-antigravity-ide-with-cli.nix {useFHS = false;};
        google-antigravity-cli = final.callPackage ./pkgs/cli.nix {};
        google-antigravity-sdk = final.python3Packages.callPackage ./pkgs/sdk.nix {};
      };
    };
}
