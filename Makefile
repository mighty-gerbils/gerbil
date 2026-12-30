all: build

BUILD=GERBIL_BUILD_FLAGS="$(MAKEFLAGS)" ./build.sh

build:
	$(BUILD)

docker ?= docker
alpine_base ?= docker.io/library/alpine:3.25
alpine_image ?= localhost/gerbil/alpine-build:$(shell git rev-parse --short HEAD)
alpine_jobs = $(or $(GERBIL_BUILD_CORES),$(patsubst -j%,%,$(filter -j%,$(MAKEFLAGS))),1)

alpine-image:
	sh dist/container/alpine-build/build.sh "$(docker)" "$(alpine_base)" "$(alpine_image)" "$(alpine_jobs)"

# everything of a release, up to a draft on the release page: dist/README.md
release:
	$(MAKE) -C dist release

install:
	DESTDIR="$(DESTDIR)" ./install.sh

boot:
	$(BUILD) prepare
	$(BUILD) gambit
	$(BUILD) boot-gxi

stage0:
	$(BUILD) stage0

stage1:
	$(BUILD) stage1

stdlib:
	$(BUILD) stdlib

libgerbil:
	$(BUILD) libgerbil

tools:
	$(BUILD) tools

# lib/js, for gxc -target js, if Gambit has the target
js:
	$(BUILD) js

rebootstrap:
	$(BUILD) env ./bootstrap.sh

rebootstrap-from-scratch:
	$(MAKE) boot-clean stage0
	GERBIL_BUILD_NOOPT=t $(MAKE) mostly-clean stage1
	$(MAKE) rebootstrap
	$(MAKE) boot-clean stage0 stage1

repl:
	$(BUILD) env gxi

bash:
	$(BUILD) env bash

check:
	./build.sh env gxtest ./...

# The documentation site, into build/doc: the app (doc/app, with pnpm) and the REPL if
# build-js has it (GERBIL_JS_REPL=yes, src/gerbil/js/README.md), then the pages from the .md
# files of the tree.
# The pages come last: make-doc puts the front page without JavaScript into the app's index.html.
doc: doc-app
	$(MAKE) doc-pages

doc-pages:
	./run.sh gxi doc/make-doc.ss build/doc
	./run.sh gxi doc/doc-index.ss build/doc/doc-index.js

# the index of the docs of each binding, for (@doc id) in the REPL; make stdlib writes it too
doc-index:
	$(BUILD) doc-index

# The signatures in the std reference against the declared types of the bindings, after make stdlib.
doc-check:
	./run.sh gxi doc/check-signatures-test.ss
	./run.sh gxi doc/check-signatures.ss

doc-examples:
	./run.sh gxi doc/check-examples-test.ss
	./run.sh gxi doc/check-examples.ss

doc-app:
	mkdir -p build/doc
	if [ -d build-js/repl ]; then rm -rf build/doc/repl && cp -R build-js/repl build/doc/repl; \
	else rm -rf build/doc/repl; \
	  echo "no build-js/repl (GERBIL_JS_REPL=yes src/gerbil/js/build.sh): the docs have no REPL"; fi
	rm -rf build/doc/app
	cd doc/app && pnpm install && pnpm build

stdlib-clean:
	rm -rf build/lib/std

tools-clean:
	rm -rf build/lib/gerbil/tools

mostly-clean: stdlib-clean tools-clean
	rm -rf build/lib/gerbil
	rm -rf build/lib/static

boot-clean: mostly-clean
	rm -rf bootstrap/lib/gerbil

clean:
	rm -rf build
	rm -rf bootstrap
	cd src/gambit && make clean

real-clean:
	rm -rf build
	rm -rf bootstrap
	cd src/gambit && make real-clean

.PHONY: all build alpine-image release install boot stage0 stage1 stdlib tools js rebootstrap repl bash check doc doc-pages doc-index doc-check doc-examples doc-app stdlib-clean tools-clean mostly-clean boot-clean clean real-clean
