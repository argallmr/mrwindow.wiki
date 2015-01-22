; docformat='rst'
;+
;
; :Purpose:
;   Demonstrate how to make a basic line plot using mrGraphics.
;
;   See also::
;       http://www.idlcoyote.com/gallery/
;       http://www.idlcoyote.com/gallery/basic_line_plot.png
;
; :Examples:
;    Save the program as "basic_line_plot_mr.pro" and run it like this::
;       IDL> .RUN basic_line_plot_mr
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
;        2014/03/01 -   Written by Matthew Argall
;-
PRO Basic_Line_Plot_MR, WINDOW=aWindow
    compile_opt strictarr
    
    ;Example data.
    data = cgDemoData(1)
    time = cgScaleVector(Findgen(N_Elements(data)), 0, 6)

    ;Plot properties.
    xtitle   = 'Time'
    ytitle   = 'Signal Strength'
    title    = 'Basic Line Plot'
    position = [0.125, 0.125, 0.9, 0.925]
    
    ;Create a window
    aWindow = MrWindow(Window_Title='Basic Line Plot')
    
    ;Draw the line plot.
    basic_line_plot = MrPlot(time, data, /CURRENT, $
                             Color    = 'red', $
                             PSym     = -16, $
                             SymColor = 'olive', $
                             SymSize  = 1.5, $
                             Title    = title, $
                             XTitle   = xtitle, $
                             YTitle   = ytitle, $
                             Position = position)
END
;*****************************************************************
; This main program shows how to call the program and produce
; various types of output.

  ; Display the plot in a  resizeable graphics window.
  Basic_Line_Plot_MR, Window=window
  
  ; Create a PostScript file.
  window.save, 'basic_line_plot_mr.ps'
  
  ; Create a PNG file.
  window.save, 'basic_line_plot_mr.png'
END