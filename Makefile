.PHONY: build watch clean

build:
	typst compile cv.typ

watch:
	typst watch cv.typ

clean:
	rm -f cv.pdf
