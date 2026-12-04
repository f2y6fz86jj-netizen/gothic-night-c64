SHELL := /bin/sh

.PHONY: all clean run

all:
	acme -o build/gothic-night.prg src/main.asm

clean:
	rm -rf build

run: all
	x64 build/gothic-night.prg
