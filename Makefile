.PHONY: build watch clean

build:
	typst compile tomas_klement_cv.typ

watch:
	typst watch tomas_klement_cv.typ

clean:
	rm -f tomas_klement_cv.pdf
