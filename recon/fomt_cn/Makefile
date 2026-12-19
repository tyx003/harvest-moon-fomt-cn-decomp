# Legacy convenience wrapper only.  The supported build is:
#     python build.py compare
# The build itself is implemented by build.py and does not require a POSIX shell.
PYTHON ?= python

.PHONY: all build compare clean check
all: ; $(PYTHON) build.py build
build: ; $(PYTHON) build.py build
compare: ; $(PYTHON) build.py compare
clean: ; $(PYTHON) build.py clean
check: ; $(PYTHON) build.py check
