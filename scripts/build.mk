build: build_32 build_64

define DOCKERFILE_BUILD_32
FROM base_previous_os_32
RUN apt update && apt install -y --no-install-recommends \
    g++ \
    xxd \
    wget \
    git \
    cmake \
    meson \
    pkg-config \
    python3-jinja2 \
    python3-yaml \
    python3-ply
WORKDIR /s
COPY . .
RUN meson setup build && DESTDIR=./prefix ninja -C build install
endef
export DOCKERFILE_BUILD_32

build_32: base_previous_os_32
	echo "$$DOCKERFILE_BUILD_32" | docker build --platform=linux/arm/v7 . -f - -t build_32
	mkdir -p build
	docker run --rm -v $(shell pwd):/o build_32 sh -c "rm -rf /o/build/mtxrpicam_32 && mv /s/build/mtxrpicam_32 /o/build/"

define DOCKERFILE_BUILD_64
FROM base_previous_os_64
RUN apt update && apt install -y --no-install-recommends \
    g++ \
    make \
    xxd \
    wget \
    git \
    cmake \
    meson \
    patch \
    pkg-config \
    python3-jinja2 \
    python3-yaml \
    python3-ply
WORKDIR /s
COPY . .
RUN meson setup build && DESTDIR=./prefix ninja -C build install
endef
export DOCKERFILE_BUILD_64

build_64: base_previous_os_64
	echo "$$DOCKERFILE_BUILD_64" | docker build --platform=linux/arm64 . -f - -t build_64
	mkdir -p build
	docker run --rm -v $(shell pwd):/o build_64 sh -c "rm -rf /o/build/mtxrpicam_64 && mv /s/build/mtxrpicam_64 /o/build/"

define DOCKERFILE_BUILD_64_MIN_EXT_LIBCAMERA
FROM base_previous_os_64
RUN apt update && apt install -y --no-install-recommends \
    g++ \
    make \
    xxd \
    wget \
    git \
    cmake \
    meson \
    patch \
    pkg-config \
    python3-jinja2 \
    python3-yaml \
    python3-ply \
    libcamera-dev=0.5.2+rpt20250903-1~bpo12+1
WORKDIR /s
COPY . .
RUN meson setup --wrap-mode=default build && DESTDIR=./prefix ninja -C build install
endef
export DOCKERFILE_BUILD_64_MIN_EXT_LIBCAMERA

build_64_min_ext_libcamera: base_previous_os_64
	echo "$$DOCKERFILE_BUILD_64_MIN_EXT_LIBCAMERA" | docker build --platform=linux/arm64 . -f - -t build_64
	mkdir -p build
	docker run --rm -v $(shell pwd):/o build_64 sh -c "rm -rf /o/build/mtxrpicam_64 && mv /s/build/mtxrpicam_64 /o/build/"
