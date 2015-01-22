; docformat='rst'
;
;+
; :Purpose:
;   Demonstrate how to make an image plot with contours overlayed using
;   MrGraphics routines.
;
;   See also::
;       http://www.idlcoyote.com/gallery/
;       http://www.idlcoyote.com/gallery/image_plot_with_contours.png
;
; :Examples:
;    Save the program as "image_plot_with_contours_mr.pro" and run it like this::
;       IDL> .RUN image_plot_with_contours_mr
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
PRO Image_Plot_With_Contours_MR, WINDOW=aWindow
    compile_opt strictarr
    
    ; Example Gaussian data.
    img = cgDemoData(26)   

    ; Set up variables for the contour plot. Normally, these values 
    ; would be passed into the program as positional and keyword parameters.
    minValue   = Floor(Min(img))
    maxValue   = Ceil(Max(img))
    nLevels    = 10
    xtitle     = 'X Axis'
    ytitle     = 'Y Axis'
    position   = [0.125, 0.125, 0.9, 0.800]
    cbposition = [0.125, 0.865, 0.9, 0.895]
    cbTitle    = 'Data Value'

    ;Contour levels
    contourLevels = cgConLevels(img, NLevels=10, MinValue=minValue)

    ; Set up colors for contour plot.
    cgLoadCT, 33, CLIP=[30,255]
    tvLCT, palette, /Get
    
    ; Open a window and return its reference to the user.
    aWindow = MrWindow(WINDOW_TITLE="Image with Contours Overlayed")
    
    ;Display the image on the display. Keep its aspect ratio.
    x = linspace(  10,  20, 101)
    y = linspace(-100, 100, 101)
    theImage = MrImage(img, x, y, /AXES, XTITLE=xtitle, YTITLE=ytitle, $
                       POSITION=position, /CURRENT, /SCALE)

    ;Overplot the contours.
    theContour = MrContour(img, x, y, LEVELS=contourLevels, NLEVELS=10, OVERPLOT=theImage, $
                           /CURRENT, COLOR='charcoal')

    ;Draw the color bar. Fit it to the location of the image.
    theCB = MrColorbar(TARGET=theImage, WIDTH=1.0, /CURRENT, PALETTE=palette, $
                       TITLE=cbTitle, CBLOCATION='Top', OFFSET=1.0)
    
END ;*****************************************************************

; This main program shows how to call the program and produce
; various types of output.

  ; Display the plot in a resizeable graphics window.
  Image_Plot_With_Contours_MR, Window=window
  
  ; Create a PostScript file.
  window.save, 'image_plot_with_contours_mr.eps'
  
  ; Create a PNG file.
  window.save, 'image_plot_with_contours_mr.png'
END