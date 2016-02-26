
MASTER = rvtpo_usersguide.pdf
MDFILES := $(wildcard *.md)
TEXFILES := $(wildcard *.tex)

all: $(MASTER)
	@ make clean
	
$(MASTER): rvtpo_usersguide.tex $(wildcard *.tex)
	@echo Building $@
	@texi2pdf $< >/dev/null
	
%.tex: %.md
	@echo knit $@ from $<
	pandoc -f markdown -t latex $< | cat > $@
	
clean:
	@ rm -f *.aux *.lof *.log *.lot *.toc Rplots.pdf
	@ rm -f *.bbl *.blg *.dvi
