{
  description = "lean";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, daily-problems-cli }:
    flake-utils.lib.eachDefaultSystem (system:
      let pkgs = nixpkgs.legacyPackages.${system}; in
      {
        devShells.default = pkgs.mkShell {
          packages = [
            pkgs.elan
            pkgs.lean-lsp-mcp   # Lean LSP MCP server (provides the `lean-lsp-mcp` binary)
            pkgs.ripgrep        # local search backend for lean-lsp-mcp
          ];
        };
      }
    );
}
