# The Cabby Development Center: a window's parts put together by dragging
# them, and the Cabby it makes beside them.
#
#   make            cdc, compiled
#   make check      type- and ownership-check it, and its style
#   make test       its tests (tests/run.sh): its window run by a script
#                   with no screen, and the program it makes compiled and run
#   make install    into $(PREFIX)/bin, with a .desktop file
#   make uninstall  takes them out again
#
# Needs Cabby 1.121.0 or newer (a text area's set_cursor, for Go to it).

CABBY   ?= cabby
PREFIX  ?= /usr/local
SOURCES := $(wildcard src/*.cby)

all: cdc

cdc: $(SOURCES)
	$(CABBY) -c src/cdc.cby -o $@

check:
	$(CABBY) --check src/cdc.cby
	$(CABBY) --style $(SOURCES)

test: cdc
	tests/run.sh ./cdc

install: cdc
	install -d $(DESTDIR)$(PREFIX)/bin $(DESTDIR)$(PREFIX)/share/applications
	install -m 755 cdc $(DESTDIR)$(PREFIX)/bin/cdc
	install -m 644 cdc.desktop $(DESTDIR)$(PREFIX)/share/applications/cdc.desktop

uninstall:
	rm -f $(DESTDIR)$(PREFIX)/bin/cdc $(DESTDIR)$(PREFIX)/share/applications/cdc.desktop

.PHONY: all check test install uninstall clean

clean:
	rm -f cdc
	rm -rf shots

# A newer Cabby: the programs built again with it. Each carries Cabby's
# runtime inside it, so a fix in Cabby (a library's, the gui's) reaches a
# program only when it's built again, not when only Cabby is.
CABBY_BUILT := $(firstword $(shell command -v $(CABBY) 2>/dev/null))
cdc: $(CABBY_BUILT)
