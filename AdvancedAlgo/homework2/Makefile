LATEXMK ?= latexmk
LATEXMKFLAGS ?= -pdf -interaction=nonstopmode -halt-on-error

SOURCES := $(sort $(wildcard [1-4]_*/[1-4]_*.tex))
EXERCISE ?= 1
WATCH_SOURCE = $(filter $(EXERCISE)_%,$(SOURCES))

.PHONY: all watch

all:
	$(LATEXMK) $(LATEXMKFLAGS) -cd $(SOURCES)

watch:
	$(LATEXMK) $(LATEXMKFLAGS) -cd -pvc -view=none $(or $(WATCH_SOURCE),$(error Set EXERCISE to 1, 2, 3 or 4))
