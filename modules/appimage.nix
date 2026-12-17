{ pkgs, ... }:
{
  programs.appimage = {
    enable = true;
    binfmt = true;
    package = pkgs.appimage-run.override {
      extraPkgs = pkgs: [
        # Required by Brawl Online's bundled WebKitGTK 4.1 / GStreamer (libdw -> libelf, libzstd)
        pkgs.elfutils
        pkgs.zstd
        pkgs.libdbusmenu-gtk3
        # Override appimage-run's default curlWithGnuTls for /usr/lib/libcurl.so.4 so
        # AppImages expecting CURL_OPENSSL_4 (e.g. Slippi Dolphin) work while keeping
        # libcurl-gnutls.so.4 from curlWithGnuTls.
        pkgs.curl
      ];
    };
  };
}
