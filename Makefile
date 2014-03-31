

# blender vars
BLENDER=/usr/bin/blender
BLENDER_FILE=../i3_Berlin/Blender/i3\ Berlin.blend

# Y-Unit
START_FRAME0=3
END_FRAME0=27

# X-Bridge
START_FRAME1=30
END_FRAME1=40

# XZ Unit
START_FRAME2=50
END_FRAME2=72

# EXTRUDER
START_FRAME3=74
END_FRAME3=83

# Y Wiring
START_FRAME4=85
END_FRAME4=96

# Z Wiring
START_FRAME5=100
END_FRAME5=110

# X Cabling + Extruder
START_FRAME6=115
END_FRAME6=122

# Calibration
START_FRAME7=130
END_FRAME7=150

# Single parts Bearings
START_FRAME20=200
END_FRAME20=202

# Single parts Cables and Electronics
START_FRAME21=210
END_FRAME21=218

# Single parts Extruder & Frame
START_FRAME22=220
END_FRAME22=229

# Single parts Motion, Nuts and Bolts
START_FRAME23=230
END_FRAME23=259

# Single parts Other
START_FRAME24=260
END_FRAME24=269

# Single parts Printed Parts
START_FRAME25=270
END_FRAME25=306

# Single part Rods
START_FRAME26=310
END_FRAME26=312



all: media optimize

media:
	mkdir media
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME0) -e $(END_FRAME0) -a
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME1) -e $(END_FRAME1) -a
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME2) -e $(END_FRAME2) -a
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME3) -e $(END_FRAME3) -a
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME4) -e $(END_FRAME4) -a
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME5) -e $(END_FRAME5) -a
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME6) -e $(END_FRAME6) -a
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME7) -e $(END_FRAME7) -a
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME20) -e $(END_FRAME20) -a
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME21) -e $(END_FRAME21) -a
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME22) -e $(END_FRAME22) -a
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME23) -e $(END_FRAME23) -a
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME24) -e $(END_FRAME24) -a
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME25) -e $(END_FRAME25) -a
	$(BLENDER) -b $(BLENDER_FILE) -o media/ -E BLENDER_RENDER -t 8 -F PNG -s $(START_FRAME26) -e $(END_FRAME26) -a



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
