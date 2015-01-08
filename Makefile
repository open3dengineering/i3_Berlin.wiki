

# blender vars
BLENDER=/Applications/Blender-2.69-OSX_10.6-x86-64/blender.app/Contents/MacOS/blender
BLENDER_FILE=../i3_Berlin/Blender/i3\ Berlin.blend

# suffix replacement vars
ASCIIDOC_SUFF=asciidoc
DOCBOOK_SUFF=xml
TMP_SUFF=tmp
HUGO_HEADER_SUFF=hugo_head

# hugo header
define HUGO_HEADER
---
Title:       "TITLE"
Description: "Welcome to this i3 Berlin building manual"
Tags:        [ "manual", "i3-berlin" ]
date:        "2015-01-01"
Authors:     "Bram de Vries"
Slug:        "SLUG"
Prev:        "/manual"
Next:        "/manual/Section-1.5-Bill-of-Materials"
---
endef

export HUGO_HEADER

all: media optimize

media:
	mkdir media
	$(BLENDER) -S Section\ 1\ Single\ Parts -b $(BLENDER_FILE) -o "media/Section_1_###.png" -E BLENDER_RENDER -t 8 -F PNG -a
	$(BLENDER) -S Section\ 2\ Y-Unit -b $(BLENDER_FILE) -o "media/Section_2_###.png" -E BLENDER_RENDER -t 8 -F PNG -a
	$(BLENDER) -S Section\ 3\ XZ-Unit -b $(BLENDER_FILE) -o "media/Section_3_###.png" -E BLENDER_RENDER -t 8 -F PNG -a
	$(BLENDER) -S Section\ 4\ Wiring -b $(BLENDER_FILE) -o "media/Section_4_###.png" -E BLENDER_RENDER -t 8 -F PNG -a
	$(BLENDER) -S Section\ 5\ Calibration -b $(BLENDER_FILE) -o "media/Section_5_###.png" -E BLENDER_RENDER -t 8 -F PNG -a


markdown:
	mkdir markdown
	# convert asciidoc to docbook 
	for i in $$(ls S*); do asciidoc --backend=docbook --out-file markdown/$${i%.$(ASCIIDOC_SUFF)}.xml $$i ; done
	# convert docbook to strict markdown
	for i in $$(ls S*); do pandoc --chapter -f docbook -t markdown_strict -o markdown/$${i%.$(ASCIIDOC_SUFF)}.tmp markdown/$${i%.$(ASCIIDOC_SUFF)}.xml && rm markdown/$${i%.$(ASCIIDOC_SUFF)}.xml ; done
	# fix image links and remove next link
	for i in $$(ls markdown/S*); do sed -e 's/media/\/media/g' -e '/\[Next\]/d' < $$i > $${i%.$(TMP_SUFF)}.md && mv $${i%.$(TMP_SUFF)}.md $$i ; done 

book: book.asc
	mkdir book
	find . \( ! -regex '.*/\..*' ! -regex '.*~' ! -name 'Makefile' ! -path './book/*' \) -type f -exec cp --parents '{}' 'book/' \;

book.asc: 
	rm -f book.asc
	for i in $$(ls S*); do echo "include::$$i[]" >> book.asc; done


CHECK_OPTIARG := $(shell which optipng 2>/dev/null)

optimize: media	 
ifdef CHECK_OPTIARG
	optipng media/*.png
else 
	@echo "Error: please install optipng ( apt-get install optipng )"
endif

clean:
	rm -fr media/

markdown-clean:
	rm -fr markdown
