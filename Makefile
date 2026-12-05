ID := dev.khcrysalis.PlumeImpactor
PROFILE ?= debug
PREFIX ?= /usr/local
APPDIR ?= /Applications

BUNDLE ?= 0

clean:
	@rm -rf ./dist
	@rm -rf ./build

macos:
	@mkdir -p dist
	@cargo build --bins --workspace --$(PROFILE)
	@cp target/$(PROFILE)/plumeimpactor dist/plumeimpactor
	@cp target/$(PROFILE)/plumesign dist/plumesign
ifeq ($(BUNDLE),1)
	@cp -R package/macos/Impactor.app dist/Impactor.app
	@vtool -arch arm64 -set-build-version 1 26.0 26.0 -output dist/plumeimpactor dist/plumeimpactor
	@cp dist/plumeimpactor dist/Impactor.app/Contents/MacOS/Impactor
	@chmod +x dist/Impactor.app/Contents/MacOS/Impactor
	@strip dist/Impactor.app/Contents/MacOS/Impactor
	@VERSION=$$(awk '/\[workspace.package\]/,/^$$/' Cargo.toml | sed -nE 's/version *= *"([^"]*)".*/\1/p'); \
		/usr/libexec/PlistBuddy -c "Set :CFBundleShortVersionString $$VERSION" ./dist/Impactor.app/Contents/Info.plist; \
		/usr/libexec/PlistBuddy -c "Set :CFBundleVersion $$VERSION" ./dist/Impactor.app/Contents/Info.plist
endif

install:
	@rm -rf $(APPDIR)/Impactor.app
	@cp -R ./dist/Impactor.app $(APPDIR)/Impactor.app
	@mkdir -p $(PREFIX)/bin
	@install -m 755 ./dist/plumesign $(PREFIX)/bin/plumesign
