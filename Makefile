
# dwm - dynamic window manager
# See LICENSE file for copyright and license details.

include config.mk

BUILD_DIR = build
SRC_DIR = src
CONFIG_DIR = config

SRC = drw.c dwm.c util.c
OBJ = $(SRC:%.c=$(BUILD_DIR)/%.o)

all: $(BUILD_DIR)/dwm

$(BUILD_DIR):
	mkdir -p $@

$(CONFIG_DIR)/config.h: default/config.def.h
	cp $< $@

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c $(CONFIG_DIR)/config.h config.mk | $(BUILD_DIR)
	$(CC) -I$(CONFIG_DIR) -I$(SRC_DIR) -c $(CFLAGS) -o $@ $<

$(BUILD_DIR)/dwm: $(OBJ)
	$(CC) -o $@ $(OBJ) $(LDFLAGS)

clean:
	rm -rf $(BUILD_DIR)

dist: clean
	mkdir -p dwm-$(VERSION)
	cp -R LICENSE Makefile README config.mk dwm.png \
		default src dwm-$(VERSION)
	tar -cf dwm-$(VERSION).tar dwm-$(VERSION)
	gzip dwm-$(VERSION).tar
	rm -rf dwm-$(VERSION)

install: all
	mkdir -p $(DESTDIR)$(PREFIX)/bin
	cp -f $(BUILD_DIR)/dwm $(DESTDIR)$(PREFIX)/bin
	chmod 755 $(DESTDIR)$(PREFIX)/bin/dwm
	mkdir -p $(DESTDIR)$(MANPREFIX)/man1
	sed "s/VERSION/$(VERSION)/g" < src/dwm.1 > $(DESTDIR)$(MANPREFIX)/man1/dwm.1
	chmod 644 $(DESTDIR)$(MANPREFIX)/man1/dwm.1

uninstall:
	rm -f $(DESTDIR)$(PREFIX)/bin/dwm \
		$(DESTDIR)$(MANPREFIX)/man1/dwm.1

.PHONY: all clean dist install uninstall

