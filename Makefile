DEV_DIR   := $(shell xcode-select -p)
SDK       := $(DEV_DIR)/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk
TOOLCHAIN := $(DEV_DIR)/Toolchains/XcodeDefault.xctoolchain/usr/bin

APP_NAME  := Hello World
BUNDLE    := build/$(APP_NAME).app

.PHONY: all build bundle run clean

all: bundle

build:
	SDKROOT=$(SDK) $(TOOLCHAIN)/swift build -c release

bundle: build
	mkdir -p "$(BUNDLE)/Contents/MacOS" "$(BUNDLE)/Contents/Resources"
	cp .build/release/HelloWorldMac "$(BUNDLE)/Contents/MacOS/"
	cp Resources/Info.plist "$(BUNDLE)/Contents/"
	codesign --force --deep --sign - "$(BUNDLE)" 2>/dev/null || true

run: bundle
	open "$(BUNDLE)"

clean:
	rm -rf .build build
