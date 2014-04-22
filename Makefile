

# blender vars
BLENDER=/usr/bin/blender
BLENDER_FILE=../i3_Berlin/Blender/i3\ Berlin.blend


all: media optimize

media:
	mkdir media
	$(BLENDER) -S Section\ 1\ Single\ Parts -t 7 -b $(BLENDER_FILE) -o "media/Section_1_###.png" -E BLENDER_RENDER -t 8 -F PNG -a
#	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME1) -e $(END_FRAME1) -a
#	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME2) -e $(END_FRAME2) -a
#	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME3) -e $(END_FRAME3) -a
#	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME4) -e $(END_FRAME4) -a
#	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME5) -e $(END_FRAME5) -a
#	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME6) -e $(END_FRAME6) -a
#	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME7) -e $(END_FRAME7) -a
#	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME20) -e $(END_FRAME20) -a
#	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME21) -e $(END_FRAME21) -a
#	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME22) -e $(END_FRAME22) -a
#	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME23) -e $(END_FRAME23) -a
#	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME24) -e $(END_FRAME24) -a
#	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME25) -e $(END_FRAME25) -a
#	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME26) -e $(END_FRAME26) -a



book.asc: book


book:
	mkdir book
	find . \( ! -regex '.*/\..*' ! -regex '.*~' ! -name 'Makefile' ! -path './book/*' \) -type f -exec cp --parents '{}' 'book/' \;

CHECK_OPTIARG := $(shell which optipng 2>/dev/null)

optimize: media	 
ifdef CHECK_OPTIARG
	optipng media/*.png
else 
	@echo "Error: please install optipng ( apt-get install optipng )"
endif

clean:
	rm -fr media/
