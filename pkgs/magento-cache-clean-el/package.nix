{
  lib,
  fetchFromGitHub,
  magento-cache-clean,
  emacsPackages,
}:

emacsPackages.melpaBuild {
  pname = "magento-cache-clean";
  version = "0.1.0-unstable-2026-11-29";

  src = fetchFromGitHub {
    owner = "emacs-magento";
    repo = "magento-cache-clean.el";
    rev = "eb2bd1f3e542fcee0de3a0a7d086ae2d86c79978";
    hash = "sha256-u1AG2/Wc0+Kd0ZfBDL/5m2eOSk5qOxDyD8XUNBGeiVI=";
  };

  postPatch = ''
    substituteInPlace magento-cache-clean.el \
      --replace-fail '("cache-clean" . nil)' '("cache-clean" . nil) ("${magento-cache-clean}/bin/cache-clean" . nil)'
  '';

  meta = {
    description = "Emacs integration for mage-os/magento-cache-clean";
    homepage = "https://github.com/emacs-magento/magento-cache-clean.el";
    license = lib.licenses.gpl3Plus;
  };
}
