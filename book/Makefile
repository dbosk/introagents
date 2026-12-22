.PHONY: all
all: book-teacher.pdf book.pdf

# The decks that the book binds, read from the \deck lines of
# book-body.tex, so that there is one list: a \deck{<directory>}{...}
# line, with or without an optional argument on the same line, or, when
# that argument takes several lines, its closing ]{<directory>}.
DECKS:=		$(shell sed -n 's/^\(\\deck\(\[[^]]*\]\)*\|\]\){\([^}]*\)}.*/\3/p' \
		  book-body.tex)
DECK_DIRS=	$(addprefix ../,${DECKS})

LATEXFLAGS+=	-shell-escape
# didactic decides from the previous pass whether a repeated citation gets
# a margin note of its own, and a decision can move the pages after it, so
# the book needs more passes than latexmk's limit.  tex.mk's own command,
# with a higher limit.
PDFLATEX=	latexmk -pdf -use-make -8bit -e '$$max_repeat=30'
TEX_PYTHONTEX=	yes

# The decks import mentipy in their PythonTeX code, and the system python3
# cannot, so PythonTeX runs in a virtualenv of the book's own, as in the
# decks' Makefiles.  --rerun=always: both editions share ltxobj.
MENTIPY_VENV=	$(CURDIR)/.venv
PYTHONTEXFLAGS=	--interpreter python:${MENTIPY_VENV}/bin/python3 --rerun=always

${MENTIPY_VENV}/bin/python3:
	mentipy init --venv ${MENTIPY_VENV}

# No older than the decks' own MENTIPY_VERSION.
MENTIPY_VERSION=	1.1
MENTIPY_STAMP=	${MENTIPY_VENV}/mentipy-${MENTIPY_VERSION}

# Order-only: the venv must exist, but its timestamp must not trigger an
# upgrade.  The PythonTeX output goes with the upgrade, since latexmk
# reruns PythonTeX only when the code changed.
${MENTIPY_STAMP}: | ${MENTIPY_VENV}/bin/python3
	${MENTIPY_VENV}/bin/python3 -m pip install 'mentipy>=${MENTIPY_VERSION}'
	${RM} ${TEX_OUTDIR}/*.pytxmcr
	touch $@

# The package with \mentipybasedir, of the same version as the module.
mentipy.sty: ${MENTIPY_STAMP}
	${MENTIPY_VENV}/bin/mentipy sty > $@

# Each deck weaves its contents.tex and tangles its examples/ with its own
# Makefile, so the book reads exactly what the deck's notes read.
DECK_TEX=	$(addsuffix /contents.tex,${DECK_DIRS})
${DECK_TEX}: %/contents.tex: %/contents.nw
	${MAKE} -C $* contents.tex examples

# security/'s support bot is woven and tangled by its own Makefile too:
# its source is an appendix, and the chapter shows four of its files.
BOT=		../security/chatbot
BOT_TEX=	$(if $(filter security,${DECKS}),${BOT}/chatbot.tex)
${BOT}/chatbot.tex: ${BOT}/chatbot.nw
	${MAKE} -C ${BOT} venv teaching chatbot.tex

# Force the decks' weave and tangle, for example after examples/ was
# removed.
.PHONY: decks
decks:
	$(foreach d,${DECK_DIRS},${MAKE} -C ${d} contents.tex examples &&) true

DECK_SRC=	$(foreach d,${DECK_DIRS},$(wildcard ${d}/abstract.tex \
		  ${d}/design.tex ${d}/search-appendices.tex ${d}/recordings.tex \
		  ${d}/preamble.tex \
		  ${d}/*.bib ${d}/literature-search/*.bib \
		  ${d}/literature-search/*.tex ${d}/figs/* \
		  ${d}/transcripts/*.txt ${d}/skills/*.md ${d}/skills/*/SKILL.md))

# The decks share one namespace in the book: a label defined in two decks
# resolves to the wrong one, and a bib key keeps one of its entries.
.PHONY: check-names
check-names: ${DECK_TEX} ${BOT_TEX}
	python3 check_labels.py book-body.tex
	python3 check_bib.py book-body.tex

book.pdf book-teacher.pdf: preamble.tex book-body.tex mentipy.sty
book.pdf book-teacher.pdf: ${DECK_TEX} ${BOT_TEX} ${DECK_SRC} | check-names

# After a book build, the recorder's .fls must list no file read from a
# _minted/ directory, which is another document's cache (preamble.tex).
# It means something only when some deck has been built standalone.
.PHONY: check-minted-cache
check-minted-cache:
	@fls="$(wildcard ltxobj/book.fls ltxobj/book-teacher.fls)"; \
	  test -n "$$fls" || { echo "no ltxobj/book*.fls: build the book first"; \
	    exit 1; }; \
	  if grep -H '^INPUT .*/_minted/' $$fls; then \
	    echo "the book read another document's minted cache"; exit 1; \
	  else echo "minted cache: only ltxobj/_minted-book ($$fls)"; fi


.PHONY: clean
clean:
	${RM} book.pdf book-teacher.pdf mentipy.sty

.PHONY: distclean
distclean: clean
	${RM} -R ${MENTIPY_VENV}


INCLUDE_MAKEFILES=../makefiles
include ${INCLUDE_MAKEFILES}/tex.mk
