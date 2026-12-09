CAPNP ?= capnp
BUILD ?= build
VERSION ?= $(shell git describe --tags --always --dirty 2>/dev/null || echo dev)
NAME = socialbox-capnp-$(VERSION)
SCHEMAS := $(shell find . -name '*.capnp' -not -path './$(BUILD)/*' | sed 's|^\./||' | LC_ALL=C sort)
.PHONY: check build dist clean

check:
	$(CAPNP) compile -o- -I . $(SCHEMAS) > /dev/null
	@echo "$(words $(SCHEMAS)) schemas compile"

$(BUILD)/socialbox-schemas.bin: $(SCHEMAS)
	mkdir -p $(BUILD)
	$(CAPNP) compile -o- -I . $(SCHEMAS) > $@.tmp
	mv $@.tmp $@

build: $(BUILD)/socialbox-schemas.bin

dist: build
	tar --sort=name --owner=0 --group=0 --numeric-owner --mtime=@0 --transform 's|^|$(NAME)/|' \
		-czf $(BUILD)/$(NAME).tar.gz README.md LICENSE $(SCHEMAS)
	cd $(BUILD) && sha256sum $(NAME).tar.gz socialbox-schemas.bin > SHA256SUMS
	@cat $(BUILD)/SHA256SUMS

clean:
	rm -rf $(BUILD)
