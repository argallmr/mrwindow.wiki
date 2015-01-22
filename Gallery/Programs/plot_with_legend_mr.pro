; docformat='rst'
;
;+
; :Purpose:
;   Demonstrate how to make a line plot with a legend using IDL's function graphics.
;
;   See also::
;       http://www.idlcoyote.com/gallery/
;       http://www.idlcoyote.com/gallery/plot_with_legend.pro
;
; :Examples:
;    Save the program as "plot_with_legend_mr.pro" and run it like this::
;       IDL> .RUN plot_with_legend_mr
;
; :Copyright:
;     Copyright (c) 2014, Matthew Argall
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
PRO Plot_With_Legend_MR, WINDOW=aWindow
    compile_opt strictarr
    
    ; Set up variables for the plot. Normally, these values would be 
    ; passed into the program as positional and keyword parameters.
    ; Create two random vectors.
    data_1 = cgDemoData(17)
    data_2 = cgDemoData(17)

    ; Calculate the data range, so you can create a plot with room at the top
    ; of the plot for the legend.
    maxData = Max(data_1) > Max(data_2)
    minData = Min(data_1) > Min(data_2)
    dataRange = maxData - minData
    yrange = [MinData, maxData + (dataRange*0.25)]

    ; Legend Properties
    items = ['Experiment 1', 'Experiment 2']
    psyms = [-15, -16]
    colors = ['red7', 'blu7']
    
    ; Create a window for the graphics.
    aWindow = MrWindow(Window_Title='Line Plot with Legend.')
    
    ; Create the plot.
    thePlot = MrPlot(data_1, PSym=-15, Color='red7', YRange=yrange, YStyle=1, $
                     XTitle='Time', YTitle='Signal', /Current)
    theOPlot = MrPlot(data_2, PSym=-16, Color='blu7', Overplot=thePlot)

    ; Add the legend.
    theLegend = MrLegend(TITLE=items, PSym=psyms, Color=colors, $
                         Target=thePlot, Location=4)
    
END ;*****************************************************************

; This main program shows how to call the program and produce
; various types of output.

  ; Display the plot in a  resizeable graphics window.
  Plot_With_Legend_MR, Window=window
  
  ; Create a PostScript file.
  window.save, 'plot_with_legend_mr.eps'
  
  ; Create a PNG file.
  window.save, 'plot_with_legend_mr.png'
END