; docformat='rst'
;
;+
; :Purpose:
;   Demonstrate how to make a line plot with a legend using MrWindow graphics.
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
    maxData   = Max(data_1) > Max(data_2)
    minData   = Min(data_1) > Min(data_2)
    dataRange = maxData - minData
    yrange    = [MinData, maxData + (dataRange*0.25)]

    ; Legend Properties
    items  = ['Experiment 1', 'Experiment 2']
    psyms  = [-15, -16]
    colors = ['red7', 'blu7']
    
    ; Create a window for the graphics.
    aWindow = MrWindow(Window_Title='Line Plot with Legend.')
    
    ; Create the plot.
    thePlot = MrPlot(data_1, PSYM=-15, COLOR='red7', YRANGE=yrange, YSTYLE=1, $
                     XTITLE='Time', YTITLE='Signal', /CURRENT)
    theOPlot = MrPlot(data_2, PSYM=-16, COLOR='blu7', OVERPLOT=thePlot)

    ; Add the legend.
    theLegend = MrLegend(LABEL=items, SYMBOL=psyms, SAMPLE_COLOR=colors, $
                         TARGET=[thePlot, theOPlot], POSITION=[0,1], /RELATIVE, $
                         /AUTO_TEXT_COLOR)
    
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