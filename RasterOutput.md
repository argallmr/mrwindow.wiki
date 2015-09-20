# Raster Files

MrSaveAs has the ability to create raster files (png, jpeg, tiff, or gif) via two different methods: 1) using IDL's built-in `write_png`, `write_jpeg`, etc. programs, and 2) using an intermediate PostScript file so that ImageMagick can doctor it up. The first option is essentially a screen capture of whatever is plotted, and is done with `cgSnapShot`. The second option requires you to have ImageMagick installed on your computer, and the results are much higher quality.

To get started, we first make the MrSaveAs object used throughout the following examples:

```
oSaveAs = obj_new('MrSaveAs')
```

* [IM Raster](#raster-file-via-imagemagick)
* [`epstopdf`](#raster-via-other)
* [Normal Raster](#normal-raster-file)

## Raster File via ImageMagick

If you have ImageMagick installed, MrSaveAs will create an intermediate PostScript file, doctor it up to look fancy, then convert it to a raster file. This can be done in two parts, by providing a filename with a ".ps" file extension, or in one part, by specifying a typical raster file extension (e.g. "png", "jpg", "tiff", "gif", or "pdf").

### Two-Part Conversion
We first need to configure the PostScript device by calling the `PS_Open` method with the output file name containing a ".ps" file extension. Next, plot the data. Finally, close the PostScript file with the `PS_Close` method.

```
;Open a PostScript file so that we can write to it.
oSaveAs -> PS_Open, 'SineWave_IM_Raster.ps'

;Create the plot, which writes to the postscript file
x = Findgen(101)/100.0
y = Sin(2 * !pi * x)
Plot, x, y, XTITLE='Time', YTITLE='Signal'

;Close the PS file, converting PS to PNG.
oSaveAs -> PS_Close, /PNG
```

By default, the object property `PS_DELETE=1`, meaning intermediate PostScript files are deleted after converting to a raster file. If you set `PS_DELETE=0`, the PostScript file will stick around and you can call `PS_Close` several times, creating different types of raster output.

### One-Part Conversion

In this example, we create a "jpeg" file, not by setting the `/JPEG` keyword to `PS_Close`, but by providing a filename with a `.jpeg` extension.

```
;Open the PostScript file
oSaveAs -> PS_Open, 'SineWave_IM_Raster.jpeg'

;Write to the postscript file
x = Findgen(101)/100.0
y = Sin(2 * !pi * x)
Plot, x, y, XTITLE='Time', YTITLE='Signal'

;Close the PostScript file
oSaveAs -> PS_Close
```

## Raster via Other

If you prefer to convert PS and EPS files with other conversion commands, you can. Here is an example of converting EPS to PDF using the UNIX `epstopdf` command.

```
;Open the EPS file
oSaveAs -> PS_Open, 'TangentWave_eps2pdf.eps', /DECOMPOSED

;Write to the EPS file
x = Findgen(101)/100.0
y = Tan(2 * !pi * x)
Plot, x, y, TITLE='Tan(x)', XTITLE='Time', YTITLE='Signal', YRANGE=[-20,20]

;Convert using "epstopdf"
oSaveAs -> PS_Close, /PDF, UNIX_CONVERT_CMD='epstopdf --autorotate=All'
```

## Normal Raster File

To create a normal raster file without the help of ImageMagick, we need to set the object property `IM_RASTER=0`.

```
;We do not want ImageMagick raster files
oSaveAs -> SetProperty, IM_RASTER=0

;Create the plot in a normal window
x = Findgen(101)/100.0
y = Cos(2 * !pi * x)
Plot, x, y, TITLE='Cos(x)', XTITLE='Time', YTITLE='Amplitude'

;Save the figure
oSaveAs -> Save, 'CosineWave_Raster.jpg'
```
