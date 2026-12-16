.PHONY: build watch watch-cs clean

build:
	typst compile tomas_klement_cv_en.typ
	typst compile tomas_klement_cv_cs.typ

watch:
	typst watch tomas_klement_cv_en.typ

watch-cs:
	typst watch tomas_klement_cv_cs.typ

clean:
	rm -f tomas_klement_cv_en.pdf tomas_klement_cv_cs.pdf
