CC ?= gcc
PKGS := libusb-1.0
CFLAGS ?= -Wall -Wextra -O2
LIBS := $(shell pkg-config --cflags --libs $(PKGS))

all: adfu probe

adfu: adfu.c
	$(CC) $(CFLAGS) -o $@ $< $(LIBS)

probe: probe.c
	$(CC) $(CFLAGS) -o $@ $< $(LIBS)

clean:
	rm -f adfu probe

.PHONY: all clean
