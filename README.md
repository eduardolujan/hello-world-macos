# Hello World macOS

App de escritorio mínima para macOS hecha con **SwiftUI** y **Swift Package Manager**.

## Requisitos

- macOS 13+
- Xcode con las Command Line Tools seleccionadas (`xcode-select -p`)

## Compilar y ejecutar

```bash
make        # compila en release y arma el bundle build/Hello World.app
make run    # compila y abre la app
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

## Estructura

```
Sources/HelloWorldMac/
├── HelloWorldApp.swift   # punto de entrada (@main)
└── ContentView.swift     # interfaz SwiftUI
Resources/Info.plist      # metadatos del bundle .app
Makefile                  # compilación + empaquetado del .app
```
