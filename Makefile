PREFIX ?= /usr
DESTDIR ?=
LIBDIR ?= $(PREFIX)/lib
SYSCONFDIR ?= /etc
UNITDIR = $(DESTDIR)$(LIBDIR)/systemd/system
APPDIR = $(DESTDIR)$(LIBDIR)/gnss-oriole
NDK_CC ?= aarch64-linux-android30-clang

.PHONY: install check bridge

install:
	install -Dm755 src/gnss-oriole-start $(APPDIR)/gnss-oriole-start
	install -Dm755 src/gnss-oriole-chain $(APPDIR)/gnss-oriole-chain
	install -Dm755 src/gnss-oriole-lto $(APPDIR)/gnss-oriole-lto
	install -Dm644 src/logdw_receiver.py $(APPDIR)/logdw_receiver.py
	for u in gnss-oriole.socket gnss-oriole.service gnss-oriole-lto.service gnss-oriole-lto.timer; do \
		install -Dm644 systemd/$$u $(UNITDIR)/$$u; \
	done
	mkdir -p $(UNITDIR)/sockets.target.wants $(UNITDIR)/timers.target.wants
	ln -sf ../gnss-oriole.socket $(UNITDIR)/sockets.target.wants/gnss-oriole.socket
	ln -sf ../gnss-oriole-lto.timer $(UNITDIR)/timers.target.wants/gnss-oriole-lto.timer
	install -Dm644 config/90-oriole-gnss.conf $(DESTDIR)$(SYSCONFDIR)/geoclue/conf.d/90-oriole-gnss.conf
	install -Dm644 systemd/gnss-oriole.tmpfiles $(DESTDIR)$(LIBDIR)/tmpfiles.d/gnss-oriole.conf

check:
	sh -n src/gnss-oriole-start
	sh -n src/gnss-oriole-chain
	sh -n src/gnss-oriole-lto
	python3 -m py_compile src/logdw_receiver.py
	python3 -m unittest discover -s tests -v

# Helpers for the private Android root (needs the Android NDK); outputs land in build/
bridge:
	mkdir -p build
	$(NDK_CC) -O2 -Wall -o build/gnss-bridge tools/gnss-bridge/gnss-bridge.c
	$(NDK_CC) -O2 -Wall -o build/fake-sensorservice tools/gnss-bridge/fake-sensorservice.c
	$(NDK_CC) -O2 -Wall -o build/preload-exec tools/gnss-bridge/preload-exec.c
	$(NDK_CC) -O2 -Wall -shared -fPIC -o build/libgnss-shim.so tools/gnss-bridge/gnss-shim.c
