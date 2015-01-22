; docformat='rst'
;+
;
; :Purpose:
;   Demonstrate how to make a basic contour plot using IDL's function graphics.
;
;   See also::
;       http://www.idlcoyote.com/gallery/
;       http://www.idlcoyote.com/gallery/basic_contour_plot.png
;
; :Examples:
;    Save the program as "basic_contour_plot_fg.pro" and run it like this::
;       IDL> .RUN basic_contour_plot_fg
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
PRO Basic_Contour_Plot_FG, WINDOW=aWindow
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
    contourLevels = cgConLevels(data, NLevels=10, MinValue=minValue)

    ; Open a window and return its reference to the user.
    aWindow = Window(WINDOW_TITLE="Basic Contour Plot")

    ;Create a contour
    ;   The labels are up-side-down for some reason. I would have to create my own
    ;   labels and use the C_Lable_Objects and C_Use_Label_Orientation
    fgContour = Contour(data, /Current, C_Value=contourLevels, C_Color='Purple', $
                        XTitle=xtitle, YTitle=ytitle, Title=title, C_Label_Show=1)

    ;Add the right and top axes
    if (!Version.Release ge 8.3) then begin
        xAxis = Axis('X', Target=fgContour, Location='Right', yrange[1], 0], $
                     TickFormat='(A1)', TickDir=1)
        yAxis = Axis('Y', Target=fgContour, Location='Top', yrange[0], 0], $
                     TickFormat='(A1)', TickDir=1)
    endif else begin
        xrange = (fgContour.Axes)[0].Range
        yrange = (fgContour.Axes)[1].Range
        xAxis = Axis('X', Target=fgContour, Location=[xrange[1], yrange[1], 0], $
                     TickFormat='(A1)', TickDir=1)
        yAxis = Axis('Y', Target=fgContour, Location=[xrange[1], yrange[0], 0], $
                     TickFormat='(A1)', TickDir=1)
    endelse
    
END ;*****************************************************************

; This main program shows how to call the program and produce
; various types of output.

  ; Display the plot in a  resizeable graphics window.
  Basic_Contour_Plot_FG, Window=window
  
  ; Create a PostScript file. Linestyles are not preserved in IDL 8.2.3 due
  ; to a bug. Only encapsulated PostScript files can be created.
  window.save, 'basic_contour_plot_fg.eps'
  
  ; Create a PNG file with a width of 600 pixels. Resolution of this
  ; PNG file is not very good.
  window.save, 'basic_contour_plot_fg.png', WIDTH=600

  ; For better resolution PNG files, make the PNG full-size, then resize it
  ; with ImageMagick. Requires ImageMagick to be installed.
  window.save, 'basic_contour_plot_fg_fullsize.png'
  Spawn, 'convert basic_contour_plot_fg_fullsize.png -resize 600 basic_contour_plot_fg_resized.png'

END