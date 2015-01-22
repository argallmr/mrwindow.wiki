; docformat='rst'
;
;+
;
; :Purpose:
;   Demonstrate how to put a grid on a line plot using MrWindow graphics.
;
;   See also::
;       http://www.idlcoyote.com/gallery/
;       http://www.idlcoyote.com/gallery/grid_plot.png
;
; :Examples:
;    Save the program as "grid_plot_mr.pro" and run it like this::
;       IDL> .RUN grid_plot_mr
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
PRO Grid_Plot_MR, WINDOW=window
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
    aWindow = MrWindow(WINDOW_TITLE="Grid on Line Plot")

    ; Draw a line plot with a grid.
    thePlot = MrPlot(time, data, XGRIDSTYLE=1, YGRIDSTYLE=1, XTICKLEN=1.0, YTICKLEN=1.0, $
                     THICK=thick, COLOR='red', XTITLE='Time', YTITLE='Signal', PSYM=-16, $
                     SYMSIZE=1.5, SYMCOLOR='blu7', CHARSIZE=1.5, /CURRENT)
    
END ;*****************************************************************

; This main program shows how to call the program and produce
; various types of output.

  ; Display the plot in a  resizeable graphics window.
  Grid_Plot_MR, Window=window
  
  ; Create a PostScript file.
  window.save, 'grid_plot_mr.ps'
  
  ; Create a PNG file.
  window.save, 'grid_plot_mr.png'

END