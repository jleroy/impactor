ID := dev.khcrysalis.PlumeImpactor
ARCH = $(shell uname -m)
ifeq ($(shell uname -s),Darwin)
OS := macos
endif
PROFILE ?= debug
PREFIX ?= /usr/local
SUFFIX ?= $(OS)-$(ARCH)

BUNDLE ?= 0
BIN1 ?=
BIN2 ?=

clean:
	@rm -rf ./dist
	@rm -rf ./build

macos:
	@mkdir -p dist
ifeq ($(and $(BIN1),$(BIN2)),)
	@cargo build --bins --workspace --$(PROFILE)
	@cp target/$(PROFILE)/plumeimpactor dist/plumeimpactor-$(SUFFIX)
	@cp target/$(PROFILE)/plumesign dist/plumesign-$(SUFFIX)
else
	@name=$$(basename $(BIN1)); \
	name=$${name%-$(OS)-*}; \
	lipo -create -output dist/$${name}-$(SUFFIX) $(BIN1) $(BIN2)
endif
ifeq ($(BUNDLE),1)
	@cp -R package/macos/Impactor.app dist/Impactor.app
	@vtool -arch x86_64 -arch arm64 -set-build-version 1 10.12 26.0 -output dist/plumeimpactor-$(SUFFIX) dist/plumeimpactor-$(SUFFIX)
	@cp dist/plumeimpactor-$(SUFFIX) dist/Impactor.app/Contents/MacOS/Impactor
	@chmod +x dist/Impactor.app/Contents/MacOS/Impactor
	@strip dist/Impactor.app/Contents/MacOS/Impactor
	@VERSION=$$(awk '/\[workspace.package\]/,/^$$/' Cargo.toml | sed -nE 's/version *= *"([^"]*)".*/\1/p'); \
		/usr/libexec/PlistBuddy -c "Set :CFBundleShortVersionString $$VERSION" ./dist/Impactor.app/Contents/Info.plist; \
		/usr/libexec/PlistBuddy -c "Set :CFBundleVersion $$VERSION" ./dist/Impactor.app/Contents/Info.plist
endif

install:
ifeq ($(OS),darwin)
	@cp -r ./dist/Impactor.app $(PREFIX)/Impactor.app
endif
