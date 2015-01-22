; docformat='rst'
;
;+
; :Purpose:
;   Demonstrate how to make a line plot with a legend using MrGraphics routines.
;
;   See also::
;       http://www.idlcoyote.com/gallery/
;       http://www.idlcoyote.com/gallery/logarithmic_pressure_plot.png
;
; :Examples:
;    Save the program as "logarithmic_pressure_plot_mr.pro" and run it like this::
;       IDL> .RUN logarithmic_pressure_plot_mr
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
PRO Logarithmic_Pressure_Plot_MR, WINDOW=aWindow
    compile_opt strictarr
    
    ; Example data. Normally passed into the program as a positional parameter.
    data   = cgScaleVector(cgDemoData(1), 30, 1200)
    height = cgScaleVector(Findgen(N_Elements(data)), 0, 6)
    thick  = 2

    ; To label minor ticks on the axis use Martin Shultz program LogLevels.
    ; Set YTICKS to one less than the number of ticks returned by LogLevels.
    ticks  = LogLevels([10,2000])
    nticks = N_Elements(ticks)

    ; Open a window and return its reference to the user.
    aWindow = MrWindow(WINDOW_TITLE="Logarithmic Pressure Plot")
    
    ; Draw a plot with the Y axis labelled as a reversed logarithmic axis.
    thePlot = MrPlot(height, data, /YLOG, YRANGE=[2000,10], YTICKS=nticks-1, $
                     YTICKV=Reverse(ticks), XTITLE='Height', YTITLE='Pressure', $
                     COLOR='Red', /CURRENT)
    
END ;*****************************************************************

; This main program shows how to call the program and produce
; various types of output.

  ; Display the plot in a  resizeable graphics window.
  Logarithmic_Pressure_Plot_MR, Window=window
  
  ; Create a PostScript file.
  window.save, 'logarithmic_pressure_plot_mr.eps'
  
  ; Create a PNG file.
  window.save, 'logarithmic_pressure_plot_mr.png'
END