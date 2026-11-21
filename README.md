# magento-package-overlay

Nix overlay providing up-to-date Magento development tools.

`n98-magerun2` and `magento-cache-clean` are packaged in nixpkgs, so this overlay no longer ships them.

## Packages

| Package | Source |
|---------|--------|
| `magento-cache-clean-el` | [emacs-magento/magento-cache-clean.el](https://github.com/emacs-magento/magento-cache-clean.el) |

`magento-cache-clean-el` depends on `magento-cache-clean` from nixpkgs, which is on `master` but not yet on `nixpkgs-unstable`, so the flake follows `master` for now.

## Usage

### As a flake overlay

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/master";
    magento-overlay.url = "github:codemanufacture/magento-package-overlay";
  };

  outputs = { nixpkgs, magento-overlay, ... }: {
    nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
      modules = [
        { nixpkgs.overlays = [ magento-overlay.overlays.default ]; }
      ];
    };
  };
}
```

### Emacs package

To use `magento-cache-clean-el` with home-manager:

```nix
programs.emacs = {
  enable = true;
  extraPackages = epkgs: [ pkgs.magento-cache-clean-el ];
};
```

## Updates

The package is checked for updates daily at 06:00 UTC via GitHub Actions. The update script can also be run manually:

```sh
./update.sh
```
