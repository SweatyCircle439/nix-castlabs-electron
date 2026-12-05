{ self, ... }: {
    systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
    ];
    perSystem = { system, ... }: {
        packages.default = self.packages.${system}.electron-castlabs;
    };
}
