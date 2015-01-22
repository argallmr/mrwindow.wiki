; docformat='rst'
;+
;
; :Purpose:
;   Demonstrate how to make a basic contour plot using MrGraphics routines.
;
;   See also::
;       http://www.idlcoyote.com/gallery/
;       http://www.idlcoyote.com/gallery/basic_contour_plot.png
;
; :Examples:
;    Save the program as "basic_contour_plot_mr.pro" and run it like this::
;       IDL> .RUN basic_contour_plot_mr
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
PRO Basic_Contour_Plot_MR, WINDOW=aWindow
    compile_opt strictarr
    
    ; Example Gaussian data.
    data = cgDemoData(26)

    ; Set up variables for the contour plot. Normally, these values 
    ; would be passed into the program as positional and keyword parameters.
    minValue = Floor(Min(data))
    nLevels = 10
    xtitle = 'X Axis'
    ytitle = 'Y Axis'
    position = [0.125, 0.125, 0.9, 0.9]
    title = 'Basic Contour Plot'

    ;Contour levels
    contourLevels = cgConLevels(data, NLEVELS=10, MINVALUE=minValue)

    ; Open a window and return its reference to the user.
    aWindow = MrWindow(WINDOW_TITLE="Basic Contour Plot")

    ; Draw the contour plot.
    theContour = MrContour(data, LEVELS=contourLevels, COLOR='purple', $
                           XTITLE=xtitle, YTITLE=ytitle, TITLE=title, /CURRENT)
    
END ;*****************************************************************

; This main program shows how to call the program and produce
; various types of output.

  ; Display the plot in a  resizeable graphics window.
  Basic_Contour_Plot_MR, Window=window
  
  ; Create a PostScript file.
  window.save, 'mrbasic_contour_plot_mr.ps'
  
  ; Create a PNG file.
  window.save, 'mrbasic_contour_plot_mr.png'
END