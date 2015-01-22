; docformat='rst'
;+
;
; :Purpose:
;   Demonstrate how to make a filled area plot using MrGraphics routines.
;
;   See also::
;       http://www.idlcoyote.com/gallery/
;       http://www.idlcoyote.com/gallery/filled_area_plot.png
;
; :Examples:
;    Save the program as "filled_area_plot_mr.pro" and run it like this::
;       IDL> .RUN filled_area_plot_mr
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
PRO Filled_Area_Plot_MR, WINDOW=awindow
    compile_opt strictarr
 
    ; Set up variables for the plot. Normally, these values would be 
    ; passed into the program as positional and keyword parameters.
    x = Findgen(101)
    y = 4 * Sin(x * !DtoR) / Exp( (x-15) / 25.)

    ; Set up the low and high x indices of the area under the curve
    ; you want to fill.
    low = 20
    high = 45

    ; Find the y indices associated with the low and high indices.
    lowY  = 4 * Sin(low * !DtoR) / Exp( (low-15) / 25.)
    highY = 4 * Sin(high * !DtoR) / Exp( (high-15) / 25.)
    indices = Value_Locate(x, [low, high])
    lowIndex = indices[0]
    highIndex = indices[1]

    ; Make sure the indices you find correspond the the right X indices.
    IF x[lowIndex] LT low THEN lowIndex = lowIndex + 1
    IF x[highIndex] GT high THEN highIndex = highIndex - 1

    ; Open a window and return its reference to the user.
    aWindow = MrWindow(WINDOW_TITLE="Filled Area Plot")

    ; Draw the plot axes.
    plot1 = MrPlot(x, y, XTitle='X Axis', YTitle='Y Axis', Color='red', $
                   Name='Function', Title='Example Using MrColorFill', /Current)

    ; Create closed polygons to color fill.
    yrange = plot1.yrange
    yMin   = yrange[0]
    xpoly  = [ low,  low, x[lowIndex:highIndex],  high, high]
    ypoly  = [yMin, lowY, y[lowIndex:highIndex], highY, yMin]

    ; Create a filled polygon and keep it in the data space.
    poly1 = MrPolygon(xpoly, ypoly, /Data, TARGET=plot1, $
                      FILL_COLOR='Dodger Blue')
                        
    ; Bring the plot forward so that it is drawn on top of the polygon
    plot1 -> Order, /Bring_Forward
END ;*****************************************************************

; This main program shows how to call the program and produce
; various types of output.

  ; Display the plot in a  resizeable graphics window.
  Fill_Area_Plot_MR, Window=window
  
  ; Create a PostScript file.
  window.save, 'filled_area_plot_mr.eps'
  
  ; Create a PNG file.
  window.save, 'filled_area_plot_mr.png'

END