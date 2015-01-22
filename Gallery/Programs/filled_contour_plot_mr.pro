; docformat='rst'
;
;+
;
; :Purpose:
;   Demonstrate how to make a filled contour plot using MrGraphics routines.
;
;   See also::
;       http://www.idlcoyote.com/gallery/
;       http://www.idlcoyote.com/gallery/filled_contour_plot_1.png
;
; :Examples:
;    Save the program as "filled_contour_plot_mr.pro" and run it like this::
;       IDL> .RUN filled_contour_plot_mr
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
PRO Filled_Contour_Plot_MR, WINDOW=aWindow
    compile_opt strictarr
    
    ; Example Gaussian data.
    data = cgDemoData(26)
   
    ;Set up variables for the contour plot. Normally, these values 
    ;would be passed into the program as positional and keyword parameters.
    minValue   = Floor(Min(data))
    maxValue   = Ceil(Max(data))
    nLevels    = 10
    xtitle     = 'X Axis'
    ytitle     = 'Y Axis'
    position   = [0.125, 0.125, 0.9, 0.800]
    cbposition = [0.125, 0.865, 0.9, 0.895]
    cbTitle    = 'Data Value'

    ;Contour Levels
    contourLevels = cgConLevels(data, NLevels=10, MinValue=minValue)
    
    ;Set up colors for contour plot.
    cgLoadCT, 33, NColors=nlevels, Bottom=1, CLIP=[30,255]
    TVLCT, palette, /GET

    ; Open a window and return its reference to the user.
    aWindow = MrWindow(WINDOW_TITLE="Filled Contour Plot")
    
    ;Draw the filled contour plot.
    theContour = MrContour(data, /FILL, LEVELS=contourLevels, C_COLORS=Bindgen(nLevels)+1B, $
                           /OUTLINE, XTITLE=xtitle, YTITLE=ytitle, PALETTE=palette, /CURRENT)

    ;Increase the top window margin to fit the colorbar
    aWindow.OYMARGIN = [4,5]

    ;Draw the color bar.
    theCB = MrColorbar(NCOLORS=nlevels, BOTTOM=1, CBLOCATION='Top', WIDTH=1.0, $
                       RANGE=[MinValue, MaxValue], DIVISIONS=nlevels, /DISCRETE, $
                       TITLE=cbTitle, TLOCATION='Top', TARGET=theContour, $
                       XTICKFORMAT='(f0.2)')
    
END ;*****************************************************************

; This main program shows how to call the program and produce
; various types of output.

  ; Display the plot in a  resizeable graphics window.
  Filled_Contour_Plot_MR, Window=window
  
  ; Create a PostScript file.
  window.save, 'filled_contour_plot_mr.ps'
  
  ; Create a PNG file.
  window.save, 'filled_contour_plot_mr.png'

END