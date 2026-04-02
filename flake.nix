{
  description = "glue-pub — the garden runtime. systemic.engineering on fly.io.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    flakes.url = "path:/Users/reed/.flakes";
    flakes.inputs.nixpkgs.follows = "nixpkgs";
    flakes.inputs.flake-utils.follows = "flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, flakes }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        beam = pkgs.beam.packages.erlang_27;
      in {
        devShells.default = pkgs.mkShell {
          buildInputs = [
            # BEAM — pinned to OTP 27
            beam.erlang
            beam.elixir
            beam.rebar3

            # Tools
            pkgs.git
            pkgs.just
            pkgs.flyctl
            pkgs.gleam
          ] ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
            pkgs.libiconv
            pkgs.apple-sdk_15
          ];

          # Phoenix manages esbuild + tailwind via mix — no need for nix versions.
          # This avoids pulling in deno (tailwindcss v4 dep) which builds from source.
          shellHook = ''
            export LANG=en_US.UTF-8
            export MIX_HOME=$PWD/.nix-mix
            export HEX_HOME=$PWD/.nix-hex
            export PATH=$MIX_HOME/bin:$HEX_HOME/bin:$PATH
            mix local.hex --force --if-missing > /dev/null 2>&1
            mix local.rebar --force --if-missing > /dev/null 2>&1
          '';
        };
      });
}
