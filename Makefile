.PHONY: project build ipa clean

project:
	xcodegen generate

build:
	TEAM_ID=$(TEAM_ID) BUNDLE_ID=$(BUNDLE_ID) ./build.sh

ipa: build
	./package_ipa.sh

clean:
	rm -rf build Hotd0gFM.xcodeproj Hotd0gFM.ipa