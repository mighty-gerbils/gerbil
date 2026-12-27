# Images and packages of Gerbil for the distributions in distros.mk.
# README.md explains them; `make help` lists the targets.

include distros.mk

# Podman if it is there, or else Docker
docker ?= $(shell command -v podman >/dev/null 2>&1 && echo podman || echo docker)

# What to build: a commit, and the version to call it. Or an existing tarball
# of source-tarball.sh, such as that of the release; then Git isn't used.
revision ?= HEAD
ifdef tarball
tag := $(patsubst gerbil-%.tar.gz,%,$(notdir $(tarball)))
else
tag ?= $(shell git describe --tags --always $(revision))
endif

jobs             ?= $(or $(GERBIL_BUILD_CORES),1)
build_args       ?=
run_args         ?=
# C is the default target of gxc; this adds JavaScript.
configure_args   ?= --enable-targets=js
package_revision ?= 1
registry         ?= localhost/gerbil
image_distros    ?= debian alpine
publish_to       ?=

source := out/source/gerbil-$(tag).tar.gz
image   = $(registry)/$*:$(tag)

.PHONY: help list images packages push source clean FORCE
.PHONY: $(distros) $(foreach d,$(distros),$d-package $d-push $d-shell $d-archive)
.PHONY: archives publish guix

help:
	@echo 'Images and packages of Gerbil, built in containers'
	@echo
	@echo '  make DISTRO            build the image $(registry)/DISTRO:$(tag)'
	@echo '  make DISTRO-package    build and check a package, into out/DISTRO'
	@echo '  make DISTRO-shell      a shell in the image'
	@echo '  make DISTRO-push       push the image to registry'
	@echo '  make DISTRO-archive    the image as a file, into out/images'
	@echo '  make images            the images of all distributions'
	@echo '  make packages          the packages of all distributions'
	@echo '  make push              push the images of all distributions'
	@echo '  make publish           publish images to Docker Hub, GitHub, Quay or any'
	@echo '                         other registry; it asks where, and for the logins'
	@echo '  make guix              build and check the Guix package; see guix/README.md'
	@echo '  make source            only the source tarball, into out/source'
	@echo '  make list              the distributions and their base images'
	@echo '  make clean             remove out; the images stay'
	@echo
	@echo '  DISTRO is one of: $(distros)'
	@echo
	@echo 'Variables:'
	@echo '  docker=$(docker)    or docker'
	@echo '  revision=$(revision)    the commit to build'
	@echo '  tag=$(tag)    the version to call it'
	@echo '  tarball=    build this source tarball, not a commit; an absolute path'
	@echo '  jobs=$(jobs)    parallel compilations in a build'
	@echo '  build_args=    more options of $(docker) build, such as --memory=8g'
	@echo '  run_args=    for guix: options of $(docker) run, such as --memory=8g'
	@echo '  configure_args=$(configure_args)    more options of configure'
	@echo '  package_revision=$(package_revision)    count the packages of one version'
	@echo '  registry=$(registry)    the prefix of the images'
	@echo '  image_distros=$(image_distros)    what publish builds'
	@echo '  publish_to=    names to publish to, without questions, such as ghcr.io/me/gerbil'
	@echo '  DISTRO_base=    another base image; see distros.mk'

list:
	@$(foreach d,$(distros),printf '%-12s %-10s %s\n' $d $($d_format) $($d_base);)

images: $(distros)
packages: $(distros:%=%-package)
push: $(distros:%=%-push)

# The same commit gives the same bytes, so that the layers stay cached.
source: $(source)
$(source): FORCE
	@mkdir -p $(@D)
ifdef tarball
	cp $(tarball) $@.new && mv $@.new $@
else
	../source-tarball.sh -o $(@D) $(tag) $(revision)
endif

build = $(docker) build -f Containerfile $(build_args) \
	--build-arg base=$($*_base) \
	--build-arg format=$($*_format) \
	--build-arg depends="$(strip $($*_depends))" \
	--build-arg build_depends="$(strip $($*_build))" \
	--build-arg tag=$(tag) \
	--build-arg jobs=$(jobs) \
	--build-arg configure_args="$(configure_args)" \
	--build-arg package_revision=$(package_revision)

$(distros): %: $(source)
	$(build) --target gerbil -t $(image) .

# The packages leave the image through a container that never runs. Podman's
# storage can be busy for a moment after a build, so try the copy twice.
$(distros:%=%-package): %-package: $(source)
	@case $(tag) in v[0-9]*|[0-9]*) ;; \
	*) echo "a package needs a version, such as v0.19, and tag is $(tag)" >&2; exit 2 ;; esac
	$(build) --target package -t localhost/gerbil/$*-package:$(tag) .
	mkdir -p out/$*
	id=$$($(docker) create localhost/gerbil/$*-package:$(tag) true) && \
	{ $(docker) cp $$id:/out/. out/$*/ || { sleep 5; $(docker) cp $$id:/out/. out/$*/; }; \
	status=$$?; $(docker) rm $$id >/dev/null; exit $$status; }
	$(docker) rmi localhost/gerbil/$*-package:$(tag) >/dev/null
	@ls -l out/$*

$(distros:%=%-shell): %-shell: %
	$(docker) run --rm -it $(image) sh

$(distros:%=%-push): %-push: %
	$(docker) push $(image)

# DISTRO-ARCH.tar.gz, with the names that publish.sh wants, whatever registry is
$(distros:%=%-archive): %-archive: $(source)
	$(build) --target gerbil -t localhost/gerbil/$*:$(tag) .
	mkdir -p out/images/$(tag)
	arch=$$($(docker) image inspect --format '{{.Architecture}}' localhost/gerbil/$*:$(tag)) && \
	$(docker) save localhost/gerbil/$*:$(tag) > out/images/$(tag)/$*-$$arch.tar && \
	gzip -f out/images/$(tag)/$*-$$arch.tar

archives: $(image_distros:%=%-archive)

# Unlike the others, it is made from the released tarball, or `tarball`.
guix:
	docker='$(docker)' jobs='$(jobs)' run_args='$(run_args)' guix/build.sh $(tarball)

publish: archives
	docker=$(docker) sh publish.sh $(tag) out/images/$(tag) $(publish_to)

clean:
	rm -rf out
