; docformat='rst'
;
;+
; :Purpose:
;   Demonstrate how to make a line plot with a legend using IDL's function graphics.
;
;   See also::
;       http://www.idlcoyote.com/gallery/
;       http://www.idlcoyote.com/gallery/logarithmic_pressure_plot.png
;
; :Examples:
;    Save the program as "logarithmic_pressure_plot_fg.pro" and run it like this::
;       IDL> .RUN logarithmic_pressure_plot_fg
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
;        2014/02/27 -   Written by Matthew Argall
;-
PRO Logarithmic_Pressure_Plot_FG, WINDOW=aWindow
    compile_opt strictarr
    
    ; Example data. Normally passed into the program as a positional parameter.
    data = cgScaleVector(cgDemoData(1), 30, 1200)
    height = cgScaleVector(Findgen(N_Elements(data)), 0, 6)
    thick = 2

    ; To label minor ticks on the axis use Martin Shultz program LogLevels.
    ; Set YTICKS to one less than the number of ticks returned by LogLevels.
    ticks = LogLevels([10,2000])
    nticks = N_Elements(ticks)

    ; Open a window and return its reference to the user.
    aWindow = Window(WINDOW_TITLE="Logarithmic Pressure Plot")
    
    ;APPROACH 1
    ;   - Neither of these seem to work on Microsoft Windows.
    
    ; Draw a plot with the Y axis labelled as a reversed logarithmic axis.
    ; Overplot the data into the axes.
    fgPlot = Plot(height, data, /Current, /NoData, /YLog, YRange=[2000,10], $
                  YTickValues=Reverse(ticks), Position=[0.15, 0.125, 0.925, 0.9], $
                  XTitle='Height', YTitle='Pressure', YMinor=5, Layout=[1,2,1])
    
    fgOPlot = Plot(height, data, Overplot=fgPlot, Color='Red')

    ;APPROACH 2
    ;   Create the plot in one step
    fgPlot = Plot(height, data, /Current, /YLOG, YRANGE=[2000,10], $
                  YTickValues=Reverse(ticks), XTitle='Height', YTitle='Pressure', $
                  Color='Red', Layout=[1,2,2])
    
END ;*****************************************************************

; This main program shows how to call the program and produce
; various types of output.

  ; Display the plot in a  resizeable graphics window.
  Logarithmic_Pressure_Plot_FG, Window=window
  
  ; Create a PostScript file. Linestyles are not preserved in IDL 8.2.3 due
  ; to a bug. Only encapsulated PostScript files can be created.
  window.save, 'logarithmic_pressure_plot_fg.eps'
  
  ; Create a PNG file with a width of 600 pixels. Resolution of this
  ; PNG file is not very good.
  window.save, 'logarithmic_pressure_plot_fg.png', WIDTH=600

  ; For better resolution PNG files, make the PNG full-size, then resize it
  ; with ImageMagick. Requires ImageMagick to be installed.
  window.save, 'logarithmic_pressure_plot_fg_fullsize.png'
  Spawn, 'logarithmic_pressure_plot_fg_fullsize.png -resize 600 logarithmic_pressure_plot_fg_resized.png'

END