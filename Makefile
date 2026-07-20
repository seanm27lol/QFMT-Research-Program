TECTONIC ?= tectonic
SOURCE := QFMT_Project_Plan.tex
PDF := QFMT_Project_Plan.pdf

.PHONY: all pdf clean

all: pdf

pdf: $(PDF)

$(PDF): $(SOURCE)
	$(TECTONIC) $(SOURCE)

clean:
	$(TECTONIC) -X clean
