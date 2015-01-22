; docformat='rst'
;
;+
; :Purpose:
;   Demonstrate how to make a line plot with a legend using IDL's function graphics.
;
;   See also::
;       http://www.idlcoyote.com/gallery/
;       http://www.idlcoyote.com/gallery/plot_with_legend.pro
;
; :Examples:
;    Save the program as "plot_with_legend_fg.pro" and run it like this::
;       IDL> .RUN plot_with_legend_fg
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
PRO Plot_With_Legend_FG, WINDOW=window
    compile_opt strictarr
    
    ; Set up variables for the plot. Normally, these values would be 
    ; passed into the program as positional and keyword parameters.
    ; Create two random vectors.
    data_1 = cgDemoData(17)
    data_2 = cgDemoData(17)

    ; Calculate the data range, so you can create a plot with room at the top
    ; of the plot for the legend.
    maxData = Max(data_1) > Max(data_2)
    minData = Min(data_1) > Min(data_2)
    dataRange = maxData - minData
    yrange = [MinData, maxData + (dataRange*0.25)]

    ; Legend Properties
    items = ['Experiment 1', 'Experiment 2']
    psyms = [-15, -16]
    colors = ['red7', 'blu7']

    ; Open a window and return its reference to the user.
    aWindow = Window(WINDOW_TITLE="Line Plot with Legend")

    ;Create the Plot
    fgPlot = Plot(data_1, /Current, Symbol='Circle', /Sym_Filled, Color='Red', $
                  YRange=yrange, YStyle=1, XTitle='Time', YTitle='Signal', $
                  Name='Experiment 1')
    fgOPlot = Plot(data_2, Symbol='Square', /Sym_Filled, Color='Blue', $
                   Overplot=ngPlot, Name='Experiment 2')

    ;Add the legend
    ;   - The legend graphic uses the NAMEs and COLORs of its TARGETs to create the legends.
    fgLegend = Legend(/Auto_Text_Color, Position=[5, 120], Target=[ngPlot, ngOPlot], /Data, $
                      Horizontal_Alignment='Left')
    
END ;*****************************************************************

; This main program shows how to call the program and produce
; various types of output.

  ; Display the plot in a  resizeable graphics window.
  Plot_With_Legend_FG, Window=window
  
  ; Create a PostScript file. Linestyles are not preserved in IDL 8.2.3 due
  ; to a bug. Only encapsulated PostScript files can be created.
  window.save, 'plot_with_legend_fg.eps'
  
  ; Create a PNG file with a width of 600 pixels. Resolution of this
  ; PNG file is not very good.
  window.save, 'plot_with_legend_fg.png', WIDTH=600

  ; For better resolution PNG files, make the PNG full-size, then resize it
  ; with ImageMagick. Requires ImageMagick to be installed.
  window.save, 'plot_with_legend_fg_fullsize.png'
  Spawn, 'convert plot_with_legend_fg_fullsize.png -resize 600 plot_with_legend_fg_resized.png'

END