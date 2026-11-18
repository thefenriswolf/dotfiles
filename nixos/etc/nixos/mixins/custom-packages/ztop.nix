{ pkgs, ... }:
let
  pname = "ztop";
in
pkgs.rustPlatform.buildRustPackage (finalAttrs: {
  pname = "ztop";
  version = "v0.3.1";

  src = pkgs.fetchFromGitHub {
    owner = "asomers";
    repo = "${pname}";
    tag = "${finalAttrs.version}";
    hash = "sha256-oflPY978e/anlhlSZjtDUnluvVkk9ani2dp+1ZnIuEg=";
  };

  # cargoDeps = pkgs.rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
  cargoHash = "sha256-EPJLHTEb+qWyeCarmsLGG+j+smFrnRmf5jjSQy+VUkE=";

  meta = with pkgs.lib; {
    description = "Display ZFS datasets' I/O in real time";
    homepage = "https://github.com/asomers/ztop";
    license = licenses.bsd2;
    maintainers = with maintainers; [ thefenriswolf ];
  };
})
