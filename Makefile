DEV_DIR    := $(shell xcode-select -p)
SDK        := $(DEV_DIR)/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk
TOOLCHAIN  := $(DEV_DIR)/Toolchains/XcodeDefault.xctoolchain/usr/bin
FRAMEWORKS := $(DEV_DIR)/Platforms/MacOSX.platform/Developer/Library/Frameworks

APP_NAME  := Hello World
BUNDLE    := build/$(APP_NAME).app
ICONSET   := build/AppIcon.iconset
ICON      := Resources/AppIcon.icns

.PHONY: all build bundle run test icon clean

all: bundle

build:
	SDKROOT=$(SDK) $(TOOLCHAIN)/swift build -c release

test:
	SDKROOT=$(SDK) DYLD_FRAMEWORK_PATH=$(FRAMEWORKS) $(TOOLCHAIN)/swift test \
		-Xswiftc -F -Xswiftc $(FRAMEWORKS) \
		-Xlinker -rpath -Xlinker $(FRAMEWORKS)

icon:
	SDKROOT=$(SDK) $(TOOLCHAIN)/swift Scripts/make-icon.swift $(ICONSET)
	iconutil -c icns $(ICONSET) -o $(ICON)

bundle: build
	mkdir -p "$(BUNDLE)/Contents/MacOS" "$(BUNDLE)/Contents/Resources"
	cp .build/release/HelloWorldMac "$(BUNDLE)/Contents/MacOS/"
	cp Resources/Info.plist "$(BUNDLE)/Contents/"
	cp $(ICON) "$(BUNDLE)/Contents/Resources/"
	codesign --force --deep --sign - "$(BUNDLE)" 2>/dev/null || true

run: bundle
	open "$(BUNDLE)"

clean:
	rm -rf .build build
