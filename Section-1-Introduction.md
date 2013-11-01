*About RepRap*

IMPORTANT: Important.

Welcome to this i3 Berlin building manual. Throughout this manual we are going to build and adjust the i3 Berlin 3D printer all the way through. 
  
But before we start doing anything we want to explain you the power and principles of open hardware, which we will illustrate with a brief history of the RepRap project.

It all started with this man: Mr. Adrian Bowyer, professor at the university of Bath in the UK. He felt inspired by a much older idea of the universal constructor, a theoretical machine by the mathematician John von Nuemann just after WW 2. This machine could reproduce itself and look for it´s own raw materials and take care of it´s own transport. Bowyer´s machine didn´t have to be that complicated, if it could only make half of it´s own parts it would already be a breakthrough. 

In the year 2004 he wrote down this idea in his manifesto: “wealth without money”. He called the project RepRap, which stands for self-replicating rapid prototyper. He decided that this project should evolve like nature, which is based on the free multiplication of information. 

These ideas inspired many around the globe, but it still took until the year 2008 before the first working RepRap actually became a mother of the next RepRap.  

This first machine was called the Darwin, and was a difficult to build and difficult to operate piece of machinery. It worked, but could also be improved. 

The first improvements came from Bowyers own lab in the shape of the Mendel. This was a much better machine, but still difficult to build, and that is where a young enthusiast from Prague came on the stage. 
His name Josef Prusa and redesigned the Mendel into the Prusa-Mendel, a much easier to build machine. And therefore much more accessible. Thousands of people build this open source machine. The software improved, as well as the electronics. A hole RepRap economy started growing and many other people started making their own printer designs. 

In 2012 Prusa did it again and made a complete new 3D printer design, which was even easier to build. He called it the Prusa i3, which stands for “iteration 3” 

We, as Open 3d Engineering started to host workshops in building the Prusa i3 in our hometown Berlin. After 50 printers build we decided to pimp up the Prusa i3, our design is called the i3 Berlin. 
This is the printer that we will build in this video. We believe that this is an even easier to build desktop 3D printer, and of course it is completely open source. 

We, nor Josef Prusa, nor Adrian Bowyer could have done anything without the vibrant RepRap community.  
We like to end this little history lesson to thank the RepRap community on the IRC and on the reprap.org website. The fantastic blogs of RichRap and Nophead. The editors of the Reprap magazine. And most of all the software developers like Kliment Yanev, Alessandro Ranellucci, Erik van der Zalm, the Arduino community and many many others. Thank you!

*i3 Berlin Design overview*

3D printers come in many varieties. There are around 400 different open source models in circulation. We took the i3 design of Josef Prusa. This has been designed especially for easy assembly and is a comfortable all-round 3D printer to start with. We changed the original open design quite a bit, but essentially it is still the same printer. 

Our 'i3 Berlin' has further improved the ease of assembly. We made the looks more consistent and clean. We also added some extra functionality like easy folding mechanism, display and electronics casing. What you cannot see from the pictures is the effort we put in debugging the mechanical parts. We have tested the parts over and over again, so we are really sure that everything fits seamlessly. 

Like every printer, this model has some disadvantages that you should keep in mind while using it. The Y unit is sensitive for torque, causing non-parallel motion of the bed. Additionally there´s the 2 Z-motors. If one of the motors jams, then the x-bridge is out of calibration. Regular checks on these issues will ensure happy printing. 

The design is published under a Free License on our github. Here you will also find a printout manual, the Blender 3D design files, the drawings for the aluminium plates, the 3D files for printing, and the complete Bill of Materials with the links to where we buy all the parts. 
If you buy all the parts specified in the BOM you'll end up spending approximately €750,-. If you would like to save yourself the hassle of sourcing the parts, you can also buy it complete as a kit from the Laydrop webshop. In addition we offer workshops every month in Berlin, where you can build your printer together with us over the course of a weekend. 

*Tools and parts you need*

There are some tools that you´ll need to build your 3D printer. You don´t need the best quality tools, but there are some things to be aware of. 

First and foremost you´ll be needing Allen wrenches. Personally I prefer a screwdriver with exchangeable bits. You will need the sizes 1, 2.5, and 3 mm regularly. In addition you will need a 5mm hook-shaped wrench. 

You will need wrenches sized: 8, 15, and 17 millimeters. They need to be open like these. The ring or rattle type of wrenches will be useless. 

It's nice to have this kind of pliers. They will help you to remove support material, as well as general gripping and holding small nuts. 

Every RepRapper needs a pincet. This is mainly used it to remove plastic remnants from the nozzle when you´re printing.

Sometimes you need to cut the brims off the plastic parts, that's what the knife is for.  
For precise measurement you will sometimes need calipers. There´s analog and digital calipers, both will do the trick. 

Analog calipers work with a vernier scale. When you are reading a measurement, look at the zero line on the moving part. The first millimeter line on the left of it is the value in whole millimeters. Next you look on the scale of the moving part to see which of the lines from 0 to 10 is perfectly in line with any of the millimeter lines. This is the value in tenths of millimeters.

Don´t be fooled by the two-decimal display of digital calipers. It depends a lot on the force you are pushing to measure. Also make sure that the zero point is set correctly. 

For measuring really exactly, you can better use a micrometer. This tool is not strictly necessary, although we recommend it. With a micrometer you can measure the diameter of the filament very accurately, which increases your print quality. An ordinary micrometer costs around 20 euros. 
 
There are several types of thermometers working with a thermocouple. These can accurately measure high temperatures and cost between 50 and 70 Euros or more. You don´t really need such a tool, but if your temperatures are behaving strangely it is a good idea to buy one. The cheaper infra red thermometers won't help you much, because they´re made for large dull areas, whereas the extruder is a small shiny area. 

There are some cables that need to be soldered. Soldering is not difficult and we will teach you how to do it.  

For gluing the magnets for the end stops you need 1-second super glue. For attaching the thermistor to the heat bed you'll need silicon. The best is heat resistant silicon, but normal silicon will do the trick as well. To glue the heat sinks to the polulu motor drivers you need special heat conductive glue. 

And of course you will need all the parts to build the printer, which are:
* milled aluminium plates
* linear rods, we use 8mm smoothened and polished stainless steel rods.
* printed parts
* stepper motors, most of them are Nema17, except for the extruder
* the electronics, we prefer RAMPS 1.4 although there are many alternatives.
* a heatbed.
* a nozzle. We use the ceramic J-Head, but again there are many viable alternatives.
* timing belts, use GT2 teeth.
* LM8UU linear bearings
* and a bunch of screws. 

The full list of all the parts and where to buy them is available from the github. If you want to save yourself the hassle of sourcing all the parts you can buy a complete kit through the webshop of Laydrop.com. 

Also on Github is the complete blender design file, and a manual for print out. 

The next chapters will take you through the whole process of putting your printer together!



