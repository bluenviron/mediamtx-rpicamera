ALPINE_IMAGE = alpine:3.25
BINFMT_IMAGE = tonistiigi/binfmt:qemu-v10.0.4
DEBIAN_BOOKWORM_IMAGE = debian:bookworm-slim
DEBIAN_TRIXIE_IMAGE = debian:trixie-slim
NODE_IMAGE = node:26-alpine3.25

help:
	@echo "usage: make [action]"
	@echo ""
	@echo "available actions:"
	@echo ""
	@echo "  format                     format code"
	@echo "  lint                       run linter"
	@echo "  build                      cross-build folders for all architectures"
	@echo "  build_32                   cross-build folder for 32-bit arch"
	@echo "  build_64                   cross-build folder for 64-bit arch"
	@echo "  build_64_min_ext_libcamera cross-build folder for 64-bit using external libcamera with min. supported version"
	@echo "  test                       run tests on all supported OSes and archs"
	@echo ""

include scripts/*.mk
