; docformat='rst'
;
;+
; :Purpose:
;   Demonstrate how to make a line plot with a legend using IDL's function graphics.
;
;   See also::
;       http://www.idlcoyote.com/gallery/
;       http://www.idlcoyote.com/gallery/additional_axes_plot_fg.pro
;
; :Examples:
;    Save the program as "additional_axes_plot_fg.pro" and run it like this::
;       IDL> .RUN additional_axes_plot_fg
;
; :Author:
;   Matthew Argall::
;       University of New Hampshire
;       Morse Hall, Room 113
;       8 College Rd.
;       Durham, NH, 03824
;       matthew.argall@wildcats.unh.edu
;
; :History:
;     Change History::
;        2014/01/11 -   Written by Matthew Argall
;-
PRO Additional_Axes_Plot_FG, WINDOW=aWindow
    compile_opt strictarr

    ;Example data
    data_1 = cgScaleVector(cgDemodata(17), 0.0, 1.0) 
    data_2 = cgScaleVector(cgDemodata(17), 0.0, 1000.0) 
    data_3 = (Findgen(101)+1) / 5 

    position = [0.15, 0.15, 0.7, 0.820] 
    thick = 2 

    ;Add the first set of data and the left axes. 
    Plot1 = Plot(data_1, Color='red', Thick=thick, Position=position, Ytitle='Data 1') 
    ay1 = Plot1['Axis 1'] 
    ay1.Color = 'red' 
    ay3 = Plot1['Axis 3'] 
    ay3.hide = 1 

    ;Add the second set of data. Turn off the axes. 
    Plot2 = Plot(data_2, /Current, AXIS_STYLE=0, Position=position, Color='green', LineStyle=2, Thick=thick) 

    ;Add the right axis 
    Axis2 = Axis('Y', Location=[(Plot2.xrange)[1], 0, 0], Target=Plot2, TextPos=1, $ 
      Color='green', Title='Data 2') 

    ;Add the third set of data. Turn off the axes 
    Plot3 = Plot(data_3, /Current, AXIS_STYLE=0, Position=position, Color='blue', LineStyle=1, Thick=thick) 

    ;Add a third axis 
    xr = Plot3.xrange 
    Axis3 = Axis('Y', Location=[xr[1]+0.25*(xr[1]-xr[0]),0,0], Target=Plot3, TextPos=1, $ 
      Color='blue', Title='Data 3', /Log) 
END ;*****************************************************************

; This main program shows how to call the program and produce
; various types of output.

  ; Display the plot in a  resizeable graphics window.
  Plot_With_Legend_FG, Window=window
  
  ; Create a PostScript file. Linestyles are not preserved in IDL 8.2.3 due
  ; to a bug. Only encapsulated PostScript files can be created.
  window.save, 'additional_axes_plot_fg.eps'
  
  ; Create a PNG file with a width of 600 pixels. Resolution of this
  ; PNG file is not very good.
  window.save, 'additional_axes_plot_fg.png', WIDTH=600

  ; For better resolution PNG files, make the PNG full-size, then resize it
  ; with ImageMagick. Requires ImageMagick to be installed.
  window.save, 'additional_axes_plot_fg_fullsize.png'
  Spawn, 'convert additional_axes_plot_fg_fullsize.png -resize 600 additional_axes_plot_fg_resized.png'

END