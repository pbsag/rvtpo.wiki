
MASTER = rvtpo_usersguide.pdf

HOMEDIR = .
MDFILES := $(wildcard $(HOMEDIR)/*.md)
TEXFILES := $(MDFILES:$(HOMEDIR)/%.md=$(HOMEDIR)/%.tex)

all: $(MASTER)
	@ make clean

docx: rvtpo_usersguide.tex $(TEXFILES)
	@ echo Building $@
	@ pandoc -s $< -o $@
	@ make clean

$(MASTER): rvtpo_usersguide.tex $(TEXFILES)
	@echo Building $@
	@texi2pdf $< >/dev/null
	
$(TEXFILES): $(HOMEDIR)/%.tex: $(HOMEDIR)/%.md
	@echo convert $@ from $<
	pandoc -f markdown -t latex $< | cat > $@
	
clean:
	@ rm -f *.aux *.lof *.log *.lot *.toc Rplots.pdf
	@ rm -f *.bbl *.blg *.dvi
