.DELETE_ON_ERROR:
.PHONY: pdf duplicates passive preview proof spelling weasels

NAME := christopher-m-finazzo-marketing-plan
HTML := $(NAME).html
PDF  := $(NAME).pdf

pdf: $(PDF)

$(PDF): $(HTML) css/style.css
	weasyprint "$<" "$@"

duplicates:
	duplicates.pl $(HTML)

passive:
	passive-voice.sh $(HTML)

preview:
	bbedit --preview $(HTML)

proof: duplicates passive weasels spelling

spelling:
	aspell --lang=en --mode=html list < $(HTML)

weasels:
	weasel-words.sh $(HTML)
