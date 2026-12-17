.PHONY: all python python_gen check test clean
# Keep recursive builds from writing the same objects at the same time.
.NOTPARALLEL:

all: python

python python_gen:
	$(MAKE) -C src $@

check: python
	@set -eu; \
	work=$$(mktemp -d); \
	trap 'rm -rf "$$work"' EXIT; \
	trap 'exit 1' HUP INT TERM; \
	cd "$$work"; \
	printf '%s\n' 'import testall' | PYTHONPATH="$(CURDIR)/lib" "$(CURDIR)/src/python"

test: check

clean:
	$(MAKE) -C src clobber

.PHONY: db
db: ; @echo No debugging needed.
