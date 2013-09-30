

# blender vars
BLENDER=/Applications/blender-2.68a-OSX_10.6-x86_64/blender.app/Contents/MacOS/blender
BLENDER_FILE=../i3_Berlin/Blender/i3\ Berlin.blend
START_FRAME0=1
END_FRAME0=72
START_FRAME1=200
END_FRAME1=240


all: media book.asc 

media:
	mkdir media
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 4 -F PNG -s $(START_FRAME0) -e $(END_FRAME0) -a
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 4 -F PNG -s $(START_FRAME1) -e $(END_FRAME1) -a

book.asc: book


book:
	mkdir book
	find . \( ! -regex '.*/\..*' ! -regex '.*~' ! -name 'Makefile' ! -path './book/*' \) -type f -exec cp --parents '{}' 'book/' \;

clean:
	rm -fr book/
	rm -fr output/
