{
  description = "Development shell for qulacs";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    # clang-format 14 matches the CI format check (.github/workflows/ci_ubuntu.yml);
    # it has been removed from nixos-unstable.
    nixpkgs-clang14.url = "github:NixOS/nixpkgs/nixos-24.05";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, nixpkgs-clang14, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        pkgsClang14 = nixpkgs-clang14.legacyPackages.${system};
      in
      {
        # Python dependencies (numpy, scipy, pytest, ...) are installed into a
        # uv-managed venv, e.g. `uv venv && uv pip install -e '.[dev]' numpy scipy`.
        # pybind11 is fetched by CMake (FetchContent), so it is not provided here.
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            gdb
            pkgsClang14.clang-tools_14
            boost
            cmake
            gnumake
            python313
            uv
            pyright
          ];

          # Prebuilt wheels installed by uv (numpy, scipy, ...) need these at runtime.
          LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [
            pkgs.stdenv.cc.cc.lib
            pkgs.zlib
          ];
        };
      }
    );
}
