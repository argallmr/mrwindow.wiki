; docformat='rst'
;+
;
; :Purpose:
;   Demonstrate how to make a basic line plot using IDL's function graphics.
;
;   See also::
;       http://www.idlcoyote.com/gallery/
;       http://www.idlcoyote.com/gallery/basic_line_plot_fg.png
;
; :Examples:
;    Save the program as "basic_line_plot_fg.pro" and run it like this::
;       IDL> .RUN basic_line_plot_fg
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
PRO Basic_Line_Plot_FG, WINDOW=aWindow
    compile_opt strictarr
    
    ; Example data.
    data = cgDemoData(1)
    time = cgScaleVector(Findgen(N_Elements(data)), 0, 6)

    ; Set up variables for the plot. Normally, these values would be 
    ; passed into the program as positional and keyword parameters.
    xtitle = 'Time'
    ytitle = 'Signal Strength'
    title = 'Basic Line Plot'
    position = [0.125, 0.125, 0.9, 0.925]
    
    ;Create a window
    aWindow = Window(Window_Title='Basic Line Plot')
    
    ; Draw the line plot.
    fgPlot = Plot(time, data, Color='red', Symbol="Circle", Sym_Color='Olive_Drab', $
                  /Sym_Filled, Sym_Size=1.0, Title=title, XTitle=xtitle, YTitle=ytitle, $
                  Position=position)
END ;*****************************************************************

; This main program shows how to call the program and produce
; various types of output.

  ; Display the plot in a  resizeable graphics window.
  Basic_Line_Plot_FG, Window=window
  
  ; Create a PostScript file.
  window.save, 'basic_line_plot_fg.ps'
  
  ; Create a PNG file.
  window.save, 'basic_line_plot_fg.png'
END