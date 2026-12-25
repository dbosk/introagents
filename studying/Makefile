# The unsuffixed PDFs are the course's main language.  A bilingual deck
# also has drivers for the other edition, notes-sv.tex and slides-sv.tex,
# and builds their PDFs too; a single-language deck deletes those two
# drivers, and the list below drops their PDFs by itself.
PDFS=		notes.pdf slides.pdf
PDFS+=		$(patsubst %.tex,%.pdf,$(wildcard notes-sv.tex slides-sv.tex))

.PHONY: all
all: ${PDFS}

LATEXFLAGS+=	-shell-escape
# The example programs' terminal sessions are run and embedded with
# PythonTeX (didactic's \runpython[transcript]), so code and output cannot
# drift apart.
TEX_PYTHONTEX=	yes
# PythonTeX's python3 cannot import the mentipy tool, so the deck has its
# own venv, which this Makefile makes.  The two jobs share an output
# directory, hence --rerun=always.
MENTIPY_VENV=	$(CURDIR)/.venv
PYTHONTEXFLAGS=	--interpreter python:${MENTIPY_VENV}/bin/python3 --rerun=always

${MENTIPY_VENV}/bin/python3:
	mentipy init --venv ${MENTIPY_VENV}

MENTIPY_VERSION=	1.1
MENTIPY_STAMP=	${MENTIPY_VENV}/mentipy-${MENTIPY_VERSION}

# Order-only: the venv must exist, but its timestamp must not trigger an
# upgrade.  The PythonTeX output goes with the upgrade, since latexmk
# reruns PythonTeX only when the code changed.
${MENTIPY_STAMP}: | ${MENTIPY_VENV}/bin/python3
	${MENTIPY_VENV}/bin/python3 -m pip install 'mentipy>=${MENTIPY_VERSION}'
	${RM} ${TEX_OUTDIR}/*.pytxmcr
	touch $@

${PDFS}: ${MENTIPY_STAMP}
# mentipy serve rewrites the QR sidecars; the PDFs must follow them.
${PDFS}: $(wildcard mentipy-obj/Q-*.pdf_tex)

# The deck is a literate program: contents.nw is the single source.
# contents.tex is woven from it and the example programs are tangled from
# it (the examples/ directory is all generated files).  noweb.mk provides
# the weave (tominted, which finds its bundled Pygments lexer itself) and
# the tangle rules.

# noweb.mk knows tangle rules only for some suffixes; declare any others
# this deck uses before including it.  (default_tangling gives each of
# them empty NOTANGLEFLAGS, which is what a teaching example wants.)
# autolang infers the minted lexer from the chunk name.
# NOWEB_SUFFIXES+=	.s .js .lean

# Teaching examples must match the slides byte for byte: no #line
# directives in the tangled sources.  Add one line per compiled language
# the deck shows.
# NOTANGLEFLAGS.c=
# NOTANGLEFLAGS.cpp=
# NOTANGLEFLAGS.hs=

SRC+=		preamble.tex
SRC+=		abstract.tex contents.tex
SRC+=		design.tex
SRC+=		search-appendices.tex
SRC+=		$(wildcard literature-search/*-chapter.tex)
SRC+=		recordings.tex
SRC+=		ltnotes.bib

# Recorded sessions with the agent, and the skill that it wrote.  They are
# data: the build never calls a language model.
SRC+=		$(wildcard transcripts/*.txt)
SRC+=		$(wildcard skills/*/SKILL.md)

# One line per tangled example program.  Recaps re-display these files
# with \inputminted, so they must be built before the PDFs.
EXAMPLES+=	examples/double.py

# noweb names the chunk labels after the woven file, and every deck's
# source is called contents.nw, so in the book (book/), which binds the
# decks into one document, two decks with a chunk of the same name would
# get the same labels.  Weave the file under its path from the root
# instead: it is the same file, but the labels are the deck's own.
NOWEB_NAME=	../$(notdir ${CURDIR})/contents.nw
contents.tex: contents.nw
	noweave ${NOWEAVEFLAGS.tex} ${NOWEB_NAME} > $@

# The generic %.py: %.nw pattern does not match across the examples/
# directory boundary, so spell out one rule per suffix.
examples/%.py: contents.nw
	@mkdir -p ${@D}
	${NOTANGLE.py}

.PHONY: examples
examples: ${EXAMPLES}

# Each driver sets its edition and inputs the shared body.
notes.pdf notes-sv.pdf: notes-body.tex
slides.pdf slides-sv.pdf: slides-body.tex

# PythonTeX writes its outputs (pythontex_data.pkl, py_*.stdout) into the
# output directory under names that do not say which job made them, and
# the two editions run different programs under the same instance
# numbers.  In one shared ltxobj, a job that latexmk rebuilds without
# rerunning PythonTeX prints the other edition's transcripts, without an
# error.  So each edition has its own output directory; the two jobs of
# one edition share it, as the two jobs of a single-language deck do.
# Exported, because latexmk -use-make asks a new make for
# ltxobj-sv/X.pytxmcr and .bbl; without the variable in its environment
# that make knows only ltxobj/ rules, and PythonTeX never runs for the
# -sv jobs (empty transcripts, exit 0).
notes-sv.pdf slides-sv.pdf: export TEX_OUTDIR=ltxobj-sv

${PDFS}: ${SRC} ${EXAMPLES}


# The records that the searches kept: about 400 pages, so a document of
# its own, built only when asked for.
hits.pdf: hits.tex $(wildcard literature-search/*-full.tex)

.PHONY: clean
clean:
	${RM} notes.pdf slides.pdf notes-sv.pdf slides-sv.pdf hits.pdf
	${RM} -R ltxobj-sv
	${RM} contents.tex
	${RM} ${EXAMPLES}


# PROJECT: adjust the relative path to the shared makefiles submodule.
INCLUDE_MAKEFILES=../makefiles
include ${INCLUDE_MAKEFILES}/tex.mk
include ${INCLUDE_MAKEFILES}/noweb.mk
