let
    sources = {
        x86_64-linux = {
            url = "https://github.com/castlabs/electron-releases/releases/download/v45.5.0%2Bwvcus/electron-v45.5.0+wvcus-linux-x64.zip";
            hash = "sha256-l8qvfyXyfXtZlFkeoZ3MB2BvBTyC8nIJ/GE1xPdGztQ=";
        };
        aarch64-linux = {
            url = "https://github.com/castlabs/electron-releases/releases/download/v45.5.0%2Bwvcus/electron-v45.5.0+wvcus-linux-arm64.zip";
            hash = "sha256-lyft23WO9Qq59vc6brtKSjcqh9xNDZiwcXmpPdl/oh8=";
        };
        x86_64-darwin = {
            url = "https://github.com/castlabs/electron-releases/releases/download/v45.5.0%2Bwvcus/electron-v45.5.0+wvcus-darwin-x64.zip";
            hash = "sha256-z9m9QRSn7oix+APXF+5AbAusLiarZHFlD7CZ490rWDo=";
        };
        aarch64-darwin = {
            url = "https://github.com/castlabs/electron-releases/releases/download/v45.5.0%2Bwvcus/electron-v45.5.0+wvcus-darwin-arm64.zip";
            hash = "sha256-Us2mLhBAFA7X1dxqUPT/R5cSte3Ferb9VMz/SSf5hHo=";
        };
    };
in
{
    perSystem =
        {
            system,
            pkgs,
            lib,
            ...
        }:
        let
            electron = pkgs.fetchzip {
                inherit (sources.${system} or (throw "Unsported platform: ${system}"))
                    url
                    hash
                    ;
                stripRoot = false;
            };
        in
        {
            packages.electron-castlabs = pkgs.buildFHSEnv {
                pname = "electron";
                version = "45.5.0";
                targetPkgs =
                    pkgs: with pkgs; [
                        # source: https://github.com/srbinov/sidra/blob/main/nix/linux.nix
                        alsa-lib
                        at-spi2-atk
                        at-spi2-core
                        atk
                        cairo
                        cups
                        dbus
                        expat
                        fontconfig
                        freetype
                        gcc-unwrapped.lib
                        gdk-pixbuf
                        glib
                        gsettings-desktop-schemas
                        gtk3
                        libdrm
                        libglvnd
                        libnotify
                        libX11
                        libxcb
                        libXcomposite
                        libXdamage
                        libXext
                        libXfixes
                        libxkbcommon
                        libXrandr
                        libxshmfence
                        libgbm
                        nspr
                        nss
                        pango
                        pipewire
                        vulkan-loader
                        wayland
                        systemd
                        libpulseaudio
                    ];
                runScript = "${electron}/electron";
                meta = {
                    homepage = "https://github.com/castlabs/electron-releases";
                    description = "Electron with castLabs DRM support";
                    platfomrs = lib.platforms.unix;
                    license = lib.licenses.mit;
                    mainProgram = "electron";
                };
            };
        };
}
