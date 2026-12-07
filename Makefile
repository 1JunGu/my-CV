# Build CV / cover letters with XeLaTeX + Biber (driven by latexmk).
#
#   make            build every document
#   make cn | en    build CV-cn / CV-en only
#   make CV-en      build by name (any <name>.tex in DOCS)
#   make watch D=CV-en   rebuild on save
#   make clean      remove intermediate files, keep PDFs
#   make distclean  remove build-*/ directories

# Auto-discovered root files: CV-*.tex and CL-*.tex (cover letters, e.g. CL-mpi.tex)
DOCS := $(basename $(wildcard CV-*.tex CL-*.tex))

LATEXMK = latexmk -xelatex -synctex=1 -interaction=nonstopmode -file-line-error
OUTDIR  = build-$(1)

.PHONY: all cn en watch clean distclean $(DOCS)

all: $(DOCS)

cn: CV-cn
en: CV-en

# Output goes to build-<name>/<name>.pdf, same layout as the VS Code LaTeX Workshop config
$(DOCS):
	$(LATEXMK) -outdir=$(call OUTDIR,$@) $@.tex

watch:
	$(LATEXMK) -pvc -outdir=$(call OUTDIR,$(D)) $(D).tex

clean:
	$(foreach d,$(DOCS),$(LATEXMK) -c -outdir=$(call OUTDIR,$(d)) $(d).tex;)

distclean:
	$(RM) -r $(foreach d,$(DOCS),$(call OUTDIR,$(d)))
