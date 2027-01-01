BLOOD ?= blood
export BLOOD_CPU := generic
PRESS := build/bloody-press

.PHONY: all check typecheck lint test verify site benchmark
all: $(PRESS)

$(PRESS): $(wildcard *.blood) Makefile
	mkdir -p build
	$(BLOOD) build -o $@

check: typecheck lint test verify
typecheck:
	$(BLOOD) check
lint:
	$(BLOOD) lint
test: $(PRESS)
	$(BLOOD) test --engine native
verify: $(PRESS)
	$(PRESS) check
site: $(PRESS)
	$(PRESS) build
benchmark: $(PRESS)
	$(PRESS) benchmark
