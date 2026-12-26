ARG ALPINE_BASE=docker.io/library/alpine:3.25
FROM ${ALPINE_BASE} AS toolchain
RUN apk add --no-cache bash build-base coreutils git linux-headers pkgconf \
    openssl-dev openssl-libs-static sqlite-dev sqlite-static zlib-dev zlib-static
ENV PATH=/opt/gerbil/bin:${PATH}

FROM toolchain AS build
WORKDIR /src
ADD boot.tar ./
ADD gambit.tar ./src/gambit/
COPY MANIFEST ./
ARG JOBS=1
RUN ./configure --prefix=/opt/gerbil --disable-shared --enable-march= \
    && make -j"$JOBS" boot
ADD gerbil.tar ./
ADD modules.tar ./build/lib/
RUN GERBIL_BUILD_CORES="$JOBS" ./build.sh container-core
COPY build-container.ss ./src/build/
RUN GERBIL_BUILD_CORES="$JOBS" ./build.sh container-modules
RUN make -j"$JOBS" libgerbil && make install

FROM toolchain
COPY --from=build /opt/gerbil /opt/gerbil
WORKDIR /work
CMD ["gxi"]
