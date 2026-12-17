THEME_DIR ?= /usr/share/sddm/themes/skong
DESTDIR ?=

THEME_FILES := Main.qml metadata.desktop theme.conf README.md LICENSE skong.png

.PHONY: test install uninstall

test:
	sddm-greeter-qt6 --test-mode --theme .

install:
	install -d "$(DESTDIR)$(THEME_DIR)"
	install -m 644 $(THEME_FILES) "$(DESTDIR)$(THEME_DIR)/"
	cp -R assets "$(DESTDIR)$(THEME_DIR)/"

uninstall:
	rm -rf "$(DESTDIR)$(THEME_DIR)"
