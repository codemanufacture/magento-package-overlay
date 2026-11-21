{
  description = "Nix overlay for Magento development tools";

  # master until NixOS/nixpkgs#590875 (magento-cache-clean) reaches nixpkgs-unstable
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/master";

  outputs =
    { self, nixpkgs }:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    in
    {
      overlays.default = final: prev: {
        magento-cache-clean-el = final.callPackage ./pkgs/magento-cache-clean-el/package.nix { };
      };

      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system}.extend self.overlays.default;
        in
        {
          inherit (pkgs) magento-cache-clean-el;
        }
      );
    };
}
