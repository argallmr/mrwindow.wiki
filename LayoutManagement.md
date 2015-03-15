# Layout Management

Layout management is accomplished using three layout objects: `MrLayoutAtom__define.pro`, `MrLayout__define.pro`, and `MrLayoutManager__define.pro`. `MrLayoutAtom` contains the layout definition -- the number of rows and columns, location of the graphic, margins, column and row spacing, etc. These properties are inherited by both the `MrLayout` and `MrLayoutManager` object. `MrLayout` objects can then be added to the `MrLayoutManager` container. If the child layout objects are being managed, the parent layout manager will synchronize all child properties with the parent's properties.

## How it Works

To see how layout management works, we will create a `Mr_Window` object, which contains a layout manager, create two `MrLayout` objects, and add them as children to the layout manager. We then retrieve the layout manager and call its `ViewGrid` method to see various aspects of the layout.

The parent *layout* is `[2,2]`, which specifies a 2-column by 2-row layout. Child layout objects are created and placed at *plot index* locations `1` and `4`. Plot indices start at 1 in the upper-left corner, then increase first from left-to-right then from top-to-bottom.

```
;Create a graphics window
win  = Mr_Window(LAYOUT=[2,2])

;Create two child layout objects and indicate that they should be managed.
l1   = obj_new('MrLayout', LAYOUT=[2,2,1])
l2   = obj_new('MrLayout', LAYOUT=[2,2,4])
l1  -> Manage
l2  -> Manage

;Add the children to the layout manager
win -> AddToLayout, l1
win -> AddToLayout, l2

;Get the manager and view the layout
win -> GetProperty, LAYOUTMGR=layoutMGR
lm  -> ViewGrid, /CURRENT
```

Visible in the graphics window are the *plot window*, *plot regions*, and *plot positions*. The *plot window*, outlined in black, marks the inner boundaries of the outer x- and y-margins, and outlines the region in which graphics can be placed. *Plot regions*, in blue, outline individual graphics and are big enough to contain the axes and axis annotations. *Plot positions*, in red and green, indicate the position of each set of axes. No blue lines are visible because, by default, the inner margins are zero, and plot positions are equal to and drawn on top of the plot regions. Increasing the inner margins causes the plot positions to shift inward from the plot region.

Numbers drawn on the inside of plot positions indicate the *plot index* of each location. If a graphic occupies a plot index location, the plot position is outlined in green instead of red.

## Add or Delete Columns and Rows

We can change the layout by adding or deleting columns and rows. To add a column, use the `AddColumn` method. By default, a single column is added to the right side of the layout. Remember, the code fragments in each section starts with that in the "How It Works" section.

```
;Add a column to the right side of the layout.
lm  -> AddColumn
lm  -> ViewGrid, /CURRENT, /DELETE
```

This increased the layout from 2x2 to 3x2. The `DELETE` keyword in `ViewGrid` deletes all graphics from the graphics window. `CURRENT` insures that the new outlines are drawn in the currently active window.

To delete the column we just added and reduce the layout back to 2x2, use the `DeleteColumn` method. If called without arguments, it deletes right-most column. A column must be empty (no graphics are located in the column) before it can be deleted.

```
;Delete the right-most column.
lm  -> DeleteColumn
lm  -> ViewGrid, /CURRENT, /DELETE
```

To add or delete rows, there is the `AddRow` and `DeleteRow` methods. If called without arguments, a single row is added or deleted from the bottom of the layout.

```
;Add a row to the bottom of the layout.
lm  -> AddRow
lm  -> ViewGrid, /CURRENT, /DELETE

;Delete the row from the bottom of the layout
lm  -> DeleteRow
lm  -> ViewGrid, /CURRENT /DELETE
```

We can also specify the column (row) after which the new column (row) should be added, and the number of columns (rows) to add. To insert two columns between the first and second column to make the layout 4x2, do

```
;Add 2 columns after column 1, increasing the layout from 2x2 to 4x2
lm -> AddColumn, 2, 1
lm -> ViewGrid, /CURRENT, /DELETE

;Delete 2 adjacent columns at and after column 2, reducing the layout from 4x2 to 2x2.
lm -> DeleteColumn, 2, 2
lm -> ViewGrid, /CURRENT, /DELETE
```

Similarly for rows,

```
;Add 2 rows after row 1
lm -> AddRow, 2, 1
lm -> ViewGrid, /CURRENT, /DELETE

;Delete 2 rows, starting with row 2.
lm -> DeleteRow, 2, 2
lm -> ViewGrid, /CURRENT, /DELETE
```

### Add Before

The same can be achieved with the `BEFORE` keyword:

```
;Add 2 columns before column 2, increasing the layout to 4x2
lm -> AddColumn, 2, 2, /BEFORE
lm -> ViewGrid, /CURRENT, /DELETE

;Delete 2 adjacent columns at and before column 3, reducing the layout to 2x2.
lm -> DeleteColumn, 2, 3, /BEFORE
lm -> ViewGrid, /CURRENT, /DELETE
```

The same process can be used to add and delete rows.

```
;Add 2 rows before row 2
lm -> AddRow, 2, 2, /BEFORE
lm -> ViewGrid, /CURRENT, /DELETE

;Delete 2 rows: rows 3 and 2
lm -> DeleteRow, 2, 3, /BEFORE
lm -> ViewGrid, /CURRENT, /DELETE
```

## Shift Columns and Rows ##

Child layout objects can be shifted from one location to another within the layout grid by using the `ShiftColumn` and `ShiftRow` methods:

```
lm -> ShiftColumn, location, nCols
lm -> ShiftRow, location, nRows
```

where `location` is the plot index or `[col, row]` location of the graphic to be shifted and `nCols` (`nRows`) are the number of columns (rows) to shift. If `nCol` is positive (negative), graphics are shifted to the right (left), and if `nRows` is positive (negative), graphics are shifted down (up).

```
;Shift right one column
lm -> ShiftColumn, 1, 1
lm -> ViewGrid, /CURRENT, /DELETE

;Shift left one column
lm -> ShiftColumn, 2, -1
lm -> ViewGrid, /CURRENT, /DELETE
```

Now shift rows

```
;Shift down one row
lm -> ShiftRow, 1, 1
lm -> ViewGrid, /CURRENT, /DELETE

;Shift up one row
lm -> ShiftRow, 3, -1
lm -> ViewGrid, /CURRENT, /DELETE
```

### Wrap Around

If you shift a graphic too many times, it will fall off the layout and cause an error. One way to prevent this is to wrap the graphic around to the other side. Column shifts wrap from left to right (or vice versa) while keeping the graphic in the same row. Row shifts wrap from top to bottom (or vice versa) while keeping the graphic in the same column.

```
;Shift 6 columns, moving the graphic from [1,1] to [1,1]
lm -> ShiftColumn, 1, 6
lm -> ViewGrid, /CURRENT, /DELETE

;Shift 4 rows, moving the graphic from [1,1] to [1,1]
lm -> ShiftRow, 1, 6
lm -> ViewGrid, /CURRENT, /DELETE
```

### Expand the Layout

Another way to prevent graphics from shifting outside the layout is to expand the layout with the `EXPAND` keyword.

```
;Shift into the 3rd column. Expand to create column 3.
lm -> ShiftColumn, 1, 2, /EXPAND
lm -> ViewGrid, /CURRENT, /DELETE

;Shift into the 3rd row. Expand to create row 3.
lm -> ShiftRow, 3, 2, /EXPAND
lm -> ViewGrid, /CURRENT, /DELETE
```

### Line Feed

The final way to prevent graphics from shifting outside the layout is to feed them into a new row or column. A positive (negative) column shift will cause a graphic to wrap around from right to left (vice versa) and shift down (up) to the next row.

When the graphic reaches the bottom of the layout and cannot be fed into a new row, there are still two more options: wrap around from bottom to top or add a new row in the appropriate place by expanding the layout.

Start by resetting the layout to 2x2 by creating the initial layout object again (copy paste from above).

```
;Start from the beginning -- the 2x2 layout with 2 child objects.
;  * Copy and Paste from above

;Shift by two columns, feeding from the first to second row.
lm -> ShiftColumn, 1, 2, /FEED
lm -> ViewGrid, /CURRENT, /DELETE

;Shift by another three columns, wrapping back to the first row.
lm -> ShiftColumn, 3, 3, /FEED, /WRAP
lm -> ViewGrid, /CURRENT, /DELETE

;Shift another three columns, feed into row three after expanding the layout.
lm -> ShiftColumn, 2, 3, /FEED, /EXPAND
lm -> ViewGrid, /CURRENT, /DELETE
```

A similar series of shifts can be performed for row shifts:

```
;Shift by two rows, feeding from column 1 to column 2.
lm -> ShiftRow, 1, 2, /FEED
lm -> ViewGrid, /CURRENT, /DELETE

;Shift by another three rows, wrapping back to column 1
lm -> ShiftRow, 2, 3, /FEED, /WRAP
lm -> ViewGrid, /CURRENT, /DELETE

;Shift by three more rows, feeding into column 3 after adding a column.
lm -> ShiftRow, 3, 3, /FEED, /EXPAND
lm -> ViewGrid, /CURRENT, /DELETE
```

## Incorporating into Graphics

MrGraphics data objects each contain a `MrLayout` object. When graphics are added to a window, their layout object is extracted and added to the window's `MrLayoutManager` container to keep all graphics in synch with the parent window. If you do not want the graphic to have the same layout as the parent window, they can be managed individually by using the `Manage` and `SetLayout` methods.