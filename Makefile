TECTONIC ?= tectonic
PT_PDF := dist/Currículo-Márcio-Sobral.pdf
EN_PDF := dist/Resume-Marcio-Sobral.pdf
LOCAL := $(wildcard contact.local.tex)
PUBLIC_PT_PDF := dist/public/Currículo-Márcio-Sobral.pdf
PUBLIC_EN_PDF := dist/public/Resume-Marcio-Sobral.pdf

.PHONY: all check public

all: $(PT_PDF) $(EN_PDF)

build/%.pdf: %.tex resume.cls $(LOCAL)
	@mkdir -p build
	$(TECTONIC) -X compile --keep-logs --outdir build $<

$(PT_PDF): build/pt.pdf
	@mkdir -p dist
	cp $< $@

$(EN_PDF): build/en.pdf
	@mkdir -p dist
	cp $< $@

public: $(PUBLIC_PT_PDF) $(PUBLIC_EN_PDF)

build/public/%-web.tex: %.tex
	@mkdir -p build/public
	printf '\\def\\resumepublic{}\\input{%s}\n' $< > $@

build/public/%-web.pdf: build/public/%-web.tex %.tex resume.cls
	$(TECTONIC) -X compile -Z search-path=. --keep-logs --outdir build/public $<

$(PUBLIC_PT_PDF): build/public/pt-web.pdf
	@mkdir -p dist/public
	cp $< $@

$(PUBLIC_EN_PDF): build/public/en-web.pdf
	@mkdir -p dist/public
	cp $< $@

check: all public
	./scripts/check.sh
