test: \
	test_previous_os_32 \
	test_previous_os_64 \
	test_current_os_32 \
	test_current_os_64

test_previous_os_32: base_previous_os_32
	docker run --rm --platform=linux/arm/v7 -v $(shell pwd):/s:ro -w /s/build/mtxrpicam_32 base_previous_os_32 bash -c "LD_LIBRARY_PATH=. TEST=1 ./mtxrpicam"

test_previous_os_64: base_previous_os_64
	docker run --rm --platform=linux/arm64 -v $(shell pwd):/s:ro -w /s/build/mtxrpicam_64 base_previous_os_64 bash -c "LD_LIBRARY_PATH=. TEST=1 ./mtxrpicam"

test_current_os_32: base_current_os_32
	docker run --rm --platform=linux/arm/v7 -v $(shell pwd):/s:ro -w /s/build/mtxrpicam_32 base_current_os_32 bash -c "LD_LIBRARY_PATH=. TEST=1 ./mtxrpicam"

test_current_os_64: base_current_os_64
	docker run --rm --platform=linux/arm64 -v $(shell pwd):/s:ro -w /s/build/mtxrpicam_64 base_current_os_64 bash -c "LD_LIBRARY_PATH=. TEST=1 ./mtxrpicam"
