{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:

buildGoModule (finalAttrs: {
  pname = "gophernotes";
  # The last release predates several interpreter fixes on master, and upstream has not
  # tagged since.
  version = "0.7.5-unstable-2026-09-01";

  src = fetchFromGitHub {
    owner = "gopherdata";
    repo = "gophernotes";
    rev = "900c58c5edf8e30c5a0aa4946b13aa914215d36c";
    hash = "sha256-Vl0wtVkKfbXHj6OzYeslRmi1FaglzQG9yaZnVnNp2DY=";
  };

  vendorHash = "sha256-ElmO0hzCoNelH53ZtCYXPdR9MGAH4Pl+RlrGZ6GKOpo=";

  meta = {
    description = "Go kernel for Jupyter notebooks";
    homepage = "https://github.com/gopherdata/gophernotes";
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.costrouc ];
    mainProgram = "gophernotes";
  };
})
