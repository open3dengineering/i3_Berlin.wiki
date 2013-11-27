Pictures Soon!

Printing can always be done by using Repetier host from your computer. Alternatives for Repetier are Cura, or Pronterface. In the printer settings you can set the Baudrate, the com port and other settings. 

When you load the object, rotate them so they are positioned with the correct face down. This L shape should be positioned like this. If you would position it like this you create unnecessary overhangs. Positioning it like this will increase the print time unnecessarily. After loading the objects to the print platform you can slice them. By default the slicer engine is set to slic3r. If you wish you can also use skeinforge. This has even more settings to control and will need considerably more time to slice the object. 

Slicing with slic3r normally needs around 10 seconds. Then you will see a visual representation of how the object will be printed. Always check if this is what you had in mind. For more detail you can walk through all the sequential layers by showing only one layer. 
After generating the G-Code Repetier will give an estimate for the print duration. Keep in mind that this is not completely accurate. Now you can print by pressing the play button. If anything goes wrong during the print you can stop. The printer will finish the last couple of commands that it already received from the computer.

If you bought a RAMPS with a smart LCD you can also print from SD card. The two main benefits is that the printer can work stand-alone, so you can take your laptop to another room if needed. The other benefit is that the G-Code transfer is much faster from an SD card than it is through the USB. This improves the print quality especially where there are many small print moves, for example in holes or curves. USB communication can hold up the print process a bit causing small blobs. 

Loading the G-Code to the SD card is done through the SD-card manager in Repetier but that is very slow since the hole G-code is transferred over USB to the SD-card pluged in the printer, if you wan't to save time and the hassle of having to connect your computer to the Printer put the SD Card in your computer and save it with a the little floppy disk like icon in the G-code tab Toolbar. Eject the SD card and put it into the LCD display. From the display menu you can now start the print. 

In the display menu you have access to a variety of manual controls. If you wish you can change menu items in the firmware through the Arduino software. 

Congratulations! You are now completely finished building your printer. Print the add-ons for the print if you don't already have them. Check the troubleshooting section for more details, and to prevent potential future problems. 

Always keep on experimenting with the slicer settings and we wish you happy printing. Join the community on the IRC and read the RepRap magazine. 
