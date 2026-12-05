{
    description = "Castlabs Electron for Nix";

    inputs = {
        flake-parts.url = "github:hercules-ci/flake-parts";
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
        import-tree.url = "github:vic/import-tree";
        flake-compat = {
            url = "github:NixOS/flake-compat";
            flake = false;
        };
    };

    outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
