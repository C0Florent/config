{
  lib,
  fetchFromGitHub,

  python3Packages,
}:

python3Packages.buildPythonApplication (finalAttrs: {
  pname = "g502-hub";
  version = "0.4.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Ahmedxsaad";
    repo = "g502-hub";
    tag = "v${finalAttrs.version}";
    hash = "sha256-U0CCqmLfSSPND+f3V8fAh/syA5XZZ+27TJ5OWi6sob4=";
  };

  nativeBuildInputs = [
  ];

  build-system = with python3Packages; [
    setuptools
  ];

  dependencies = with python3Packages; [
    pyside6
    numpy
    pygobject3
    dbus-fast
    evdev
  ];

  postInstall = ''
    install -Dm644 packaging/g502-hub.desktop -t $out/share/applications/
    install -Dm644 udev/70-g502-hub.rules -t $out/etc/udev/rules.d/
  '';

  doCheck = true;

  meta = {
    description = "Unofficial G HUB alternative for the Logitech G502 HERO: DPI, lighting, buttons, macros, profiles and game rules";
    homepage = "https://g502hub.ahmedxsaad.me/";
    maintainers = [ ];
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
    mainProgram = "g502-hub";
  };
})
