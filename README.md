# Hello World macOS

App de escritorio mínima para macOS hecha con **SwiftUI** y **Swift Package Manager**.

Incluye:

- Ventana principal con un contador
- Ventana "Acerca de" (botón en la barra de herramientas)
- Ventana de Ajustes (⌘,) para mostrar u ocultar el contador
- Icono de la app generado por script
- Tests unitarios con [Swift Testing](https://github.com/swiftlang/swift-testing)

## Requisitos

- macOS 13+
- Xcode con las Command Line Tools seleccionadas (`xcode-select -p`)

## Compilar y ejecutar

```bash
make        # compila en release y arma el bundle build/Hello World.app
make run    # compila y abre la app
make test   # corre los tests
make icon   # regenera Resources/AppIcon.icns
make clean  # limpia los artefactos
```

También puedes compilar solo el binario con SwiftPM:

```bash
swift build
swift run
```

> **Nota:** este proyecto compila con el toolchain de Xcode directamente.
> Si `xcrun`/`xcodebuild` fallan en tu máquina (por ejemplo, Xcode 16.2 sobre
> macOS 26), el Makefile evita `xcrun` y usa el SDK y el toolchain por ruta.
> En ese caso ejecuta `make` con el GNU make de Xcode:
> `PATH=/Applications/Xcode.app/Contents/Developer/usr/bin:$PATH make`

## Estructura

```
Sources/
├── HelloWorldCore/
│   └── Counter.swift     # lógica testeable del contador
└── HelloWorldMac/
    ├── HelloWorldApp.swift   # punto de entrada (@main) y escenas
    ├── ContentView.swift     # ventana principal
    ├── AboutView.swift       # ventana "Acerca de"
    └── SettingsView.swift    # ventana de Ajustes
Tests/HelloWorldCoreTests/
└── CounterTests.swift    # tests del contador
Scripts/make-icon.swift   # genera el icono en todos los tamaños
Resources/Info.plist      # metadatos del bundle .app
Makefile                  # compilación + empaquetado del .app
```
