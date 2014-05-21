

# blender vars
BLENDER=/Applications/Blender-2.69-OSX_10.6-x86-64/blender.app/Contents/MacOS/blender
BLENDER_FILE=../i3_Berlin/Blender/i3\ Berlin.blend


all: media optimize

media:
	mkdir media
	$(BLENDER) -S Section\ 1\ Single\ Parts -b $(BLENDER_FILE) -o "media/Section_1_###.png" -E BLENDER_RENDER -t 8 -F PNG -a
	$(BLENDER) -S Section\ 2\ Y-Unit -b $(BLENDER_FILE) -o "media/Section_2_###.png" -E BLENDER_RENDER -t 8 -F PNG -a
	$(BLENDER) -S Section\ 3\ XZ-Unit -b $(BLENDER_FILE) -o "media/Section_3_###.png" -E BLENDER_RENDER -t 8 -F PNG -a
	$(BLENDER) -S Section\ 4\ Wiring -b $(BLENDER_FILE) -o "media/Section_4_###.png" -E BLENDER_RENDER -t 8 -F PNG -a
	$(BLENDER) -S Section\ 5\ Calibration -b $(BLENDER_FILE) -o "media/Section_5_###.png" -E BLENDER_RENDER -t 8 -F PNG -a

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
