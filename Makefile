SHELL := /bin/bash
.DELETE_ON_ERROR:

APP := Super Command CV Helper.app
BUNDLE := build/$(APP)
EXECUTABLE := $(BUNDLE)/Contents/MacOS/SuperCVHelper
ARCH := $(shell uname -m)
INSTALL_DIR ?= $(HOME)/Applications
export INSTALL_DIR

.PHONY: build test install clean

build: build/Super\ Command\ CV\ Helper.app/Contents/MacOS/SuperCVHelper
	@/usr/bin/codesign --verify --deep --strict "$(BUNDLE)"

build/Super\ Command\ CV\ Helper.app/Contents/MacOS/SuperCVHelper: Sources/main.swift Info.plist Makefile
	@/usr/bin/plutil -lint Info.plist
	@echo "Building $(APP) ($(ARCH))"
	@set -eu; \
	test ! -L build; \
	mkdir -p build; \
	work=$$(mktemp -d build/.bundle.XXXXXXXX); \
	trap 'rm -rf "$$work"' EXIT; \
	bundle="$$work/$(APP)"; \
	mkdir -p "$$bundle/Contents/MacOS"; \
	cp Info.plist "$$bundle/Contents/Info.plist"; \
	/usr/bin/xcrun --sdk macosx swiftc -swift-version 5 -O \
	    -target "$(ARCH)-apple-macos13.0" -module-cache-path build/ModuleCache \
	    Sources/main.swift -o "$$bundle/Contents/MacOS/SuperCVHelper"; \
	/usr/bin/codesign --force --sign - --identifier local.supercommandcv.helper "$$bundle"; \
	/usr/bin/codesign --verify --deep --strict "$$bundle"; \
	rm -rf "$(BUNDLE)"; \
	mv "$$bundle" "$(BUNDLE)"

test: build
	@set -eu; \
	if [[ "$(VERBOSE)" == 1 ]]; then exec "$(EXECUTABLE)" --self-test; fi; \
	log=$$(mktemp build/.self-test.XXXXXXXX); \
	trap 'rm -f "$$log"' EXIT; \
	if "$(EXECUTABLE)" --self-test 2>"$$log"; then \
	    awk '$$0 == "sandbox_extension_consume failed: 1 (Operation not permitted)" { n++; next } \
	        { print } END { if (n) printf "macOS: %d sandbox_extension_consume warnings on the test pasteboard. Full log: make test VERBOSE=1\n", n }' "$$log" >&2; \
	else \
	    result=$$?; cat "$$log" >&2; exit "$$result"; \
	fi

install: test
	@set -eu; \
	: "$${INSTALL_DIR:?INSTALL_DIR must not be empty}"; \
	dest="$$INSTALL_DIR/$(APP)"; \
	if [[ -e "$$dest" || -L "$$dest" ]]; then \
	    echo "Already exists: $$dest. Quit the app and move the old copy aside first." >&2; \
	    exit 1; \
	fi; \
	mkdir -p "$$INSTALL_DIR"; \
	work=$$(mktemp -d "$$INSTALL_DIR/.supercv.XXXXXXXX"); \
	trap 'rm -rf "$$work"' EXIT; \
	/usr/bin/ditto "$(BUNDLE)" "$$work/$(APP)"; \
	/usr/bin/codesign --verify --deep --strict "$$work/$(APP)"; \
	mv -n "$$work/$(APP)" "$$INSTALL_DIR/"; \
	test ! -e "$$work/$(APP)"; \
	echo "Installed: $$dest"

clean:
	@test ! -L build && rm -rf "$(BUNDLE)" build/ModuleCache
