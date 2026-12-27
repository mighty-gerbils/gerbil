# A release of Gerbil, from its tag to the files on the release page.
# README.md explains the steps; `make help` lists them.

# The version to release: a tag that is on git.cons.io already
tag    ?=
remote ?= origin
repo   ?= mighty-gerbils/gerbil
title  ?= Gerbil $(tag)
# A Markdown file for the text of the draft
notes  ?=
jobs   ?= $(or $(GERBIL_BUILD_CORES),1)
docker ?= $(shell command -v podman >/dev/null 2>&1 && echo podman || echo docker)

# Where the big builds run: github has machines for them, of both architectures;
# local is this one, with Linux packages for its own architecture only.
builds ?= github
linux  ?= $(builds)
machine := $(shell uname -m)
include container/distros.mk
# Arch Linux is only for x86-64.
linux_distros ?= $(if $(filter x86_64,$(machine)),$(distros),$(filter-out archlinux,$(distros)))

# That of Gerbil, with three numbers: 0.19.0 for v0.19, and 0.19.1 for v0.19.1
version      = $(tag:v%=%)
npm_version ?= $(shell echo '$(version)' | \
    awk -F. '/^[0-9]+\.[0-9]+(\.[0-9]+)?$$/ { print $$1 "." $$2 "." $$3 + 0 }')

# The images to publish: of every distribution that has a package
image_distros ?= $(if $(filter github,$(linux)),$(distros),$(linux_distros))
# Names such as ghcr.io/me/gerbil. Without them it asks.
publish_to    ?=

out      = $(CURDIR)/out/$(tag)
# What goes on the release page, and nothing else
files    = $(out)/files
tarball  = $(files)/gerbil-$(tag).tar.gz
done     = $(out)/done

.PHONY: help release preflight source github-start check-source npm linux sums draft
.PHONY: published images-publish npm-publish macports-publish clean need-tag print-npm-version
# In the order they are written: each step is a big build by itself.
.NOTPARALLEL:

help:
	@echo 'A release of Gerbil, from its tag'
	@echo
	@echo '  make release tag=v0.19.1     everything below, up to a draft on $(repo)'
	@echo '    preflight      is the tag pushed, and are the programs here'
	@echo '    source         the source tarball'
	@echo '    github-start   start the builds on GitHub, all at the same time'
	@echo '    check-source   the tarball builds in a container without Git or network'
	@echo '    npm            the npm packages, tested but not published'
	@echo '    linux          the Linux packages, when they are built'
	@echo '    sums           SHA256SUMS'
	@echo '    draft          upload to a draft release; it is never published here'
	@echo
	@echo 'Finished steps are not repeated. After you publish the draft:'
	@echo
	@echo '  make published tag=v0.19.1   point Homebrew, MacPorts and Guix at it'
	@echo '  make images-publish tag=v0.19.1  container images, to Docker Hub, GitHub,'
	@echo '                               Quay or any other registry; it asks for logins'
	@echo '  make npm-publish tag=v0.19.1 publish the npm packages, for good'
	@echo '                               otp=CODE is the one of your authenticator'
	@echo '  make macports-publish tag=v0.19.1  send the port to MacPorts, once the new'
	@echo '                               recipe is committed'
	@echo
	@echo 'Variables:'
	@echo '  notes=FILE         the text of the draft, in Markdown; an absolute path'
	@echo '  npm_version=X.Y.Z  of gerbil-scheme, if not that of the tag; only with builds=local'
	@echo '  title=TITLE        its title; "Gerbil TAG" by default'
	@echo '  builds=$(builds)      or local: everything on this machine'
	@echo '  linux=$(linux)       the same for only the Linux packages; local ones are'
	@echo '                     for the processor of this machine'
	@echo '  linux_distros=...  for linux=local; all of container/distros.mk by default'
	@echo '  image_distros=...  the images to publish; all by default'
	@echo '  publish_to=NAMES   where to, without questions, such as ghcr.io/me/gerbil'
	@echo '  jobs=$(jobs)             parallel compilations of the builds here'

release: preflight source github-start check-source npm linux sums draft

need-tag:
	@case '$(tag)' in v[0-9]*) ;; \
	*) echo 'which version? For example: make release tag=v0.19.1' >&2; exit 2 ;; esac
	@mkdir -p $(files) $(done) $(out)/npm

preflight: need-tag
	sh release.sh preflight $(tag) $(remote) $(repo) $(builds) $(linux) $(docker) $(out) $(notes)

source: $(tarball)
$(tarball): | need-tag
	./source-tarball.sh -o $(files) $(tag)

github-start: need-tag
ifneq ($(filter github,$(builds) $(linux)),)
	sh container/github.sh start $(tag)
endif

check-source: $(done)/check-source
$(done)/check-source: $(tarball)
ifeq ($(builds),github)
	sh container/github.sh check-source $(tag) $(tarball)
else
	docker=$(docker) ./check-source-tarball.sh $(tarball) $(jobs)
endif
	touch $@

npm: $(done)/npm-$(npm_version)
$(done)/npm-$(npm_version): $(tarball)
	@[ -n '$(npm_version)' ] || { echo 'which npm_version for $(tag)?' >&2; exit 2; }
	rm -f $(out)/npm/*.tgz
ifeq ($(builds),github)
	sh container/github.sh npm $(tag) $(out)/npm $(tarball)
else
	GERBIL_BUILD_CORES=$(jobs) npm/build.sh -o $(out)/npm $(tarball) $(npm_version)
endif
	@[ -f $(out)/npm/gerbil-scheme-$(npm_version).tgz ] || { \
	    echo 'gerbil-scheme is not $(npm_version); only builds=local can choose that' >&2; exit 1; }
	touch $@

# For the build on GitHub
print-npm-version:
	@echo '$(npm_version)'

linux: $(done)/linux-$(linux)
ifeq ($(linux),github)
$(done)/linux-github: $(tarball)
	sh container/github.sh fetch $(tag) $(files)
	touch $@
else
$(done)/linux-local: $(linux_distros:%=$(done)/linux-%)
	touch $@
$(done)/linux-%: $(tarball)
	rm -rf container/out/$*
	$(MAKE) -C container $*-package docker=$(docker) tarball=$(tarball) jobs=$(jobs)
	cp container/out/$*/* $(files)/
	touch $@
endif

# GitHub changes a ~ in a name to a dot, so have the same names everywhere.
sums: need-tag
	rm -f $(tarball).[0-9]*
	cd $(files) && for file in *~*; do \
	    [ ! -f "$$file" ] || mv "$$file" "$$(echo "$$file" | tr '~' .)"; done
	cd $(files) && rm -f SHA256SUMS && sha256sum -- * > ../SHA256SUMS && mv ../SHA256SUMS .
	@cat $(files)/SHA256SUMS

draft: need-tag
	sh release.sh draft $(tag) $(repo) '$(title)' $(files) $(notes)

# release.sh draft with a stand-in for fj; it needs jq, and no network
check-release:
	sh release-test.sh

published: need-tag
	sh release.sh published $(tag) $(repo) $(tarball)
	macos/release.sh $(tag) $(tarball)
	container/guix/release.sh $(tag) $(tarball)
	@echo
	@echo 'Now commit the recipes, and have the bottles built: macos/README.md.'
	@echo 'Then: make macports-publish npm-publish tag=$(tag)'

# With GitHub, the images are of the same builds as the packages.
images-publish: need-tag
	sh release.sh published $(tag) $(repo) $(tarball)
ifeq ($(linux),github)
	dir=$$(mktemp -d $(out)/images.XXXXXX) && \
	sh container/github.sh images $(tag) $$dir $(tarball) $(image_distros) && \
	echo "the images are in $$dir" && \
	docker=$(docker) sh container/publish.sh $(tag) $$dir $(publish_to)
else
	$(MAKE) -C container publish docker=$(docker) tarball=$(tarball) jobs=$(jobs) \
	    image_distros='$(image_distros)' publish_to='$(publish_to)'
endif

npm-publish: need-tag
	sh release.sh published $(tag) $(repo) $(tarball)
	npm/publish.sh $(out)/npm $(if $(otp),--otp $(otp))

# MacPorts takes only pull requests on GitHub, so that gets a copy of our port.
macports-publish: need-tag
	sh release.sh published $(tag) $(repo) $(tarball)
	grep -Eq '^version +$(subst .,\.,$(version))$$' macos/macports/lang/gerbil-scheme/Portfile || \
	    { echo 'the port is not for $(tag): make published, and commit it' >&2; exit 1; }
	macos/port.sh submit

clean:
	rm -rf out
