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
    rev = "dddfda1eda6f8dccc743e19d7c66473c8956874c";
    hash = "sha256-hKt4UuGs8FFgMKni7JXvL0DW6n9gnu5+s8rZ3Zzc1U4=";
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
