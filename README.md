# Cabby Development Center

Put a window together by dragging its parts, and get the Cabby that makes
it, beside it. It's for trying an idea out quickly, on a computer or as an
Android app.

## How it works

- **The parts, at the left.** Label, Button, Text box, Text area, List,
  Check box, Drop-down, Slider, Canvas and Line; and, to lay them out, Row
  (side by side), Column (one under another) and Tabs (pages).
- **The window, in the middle,** as it will look on a computer, or on a
  phone in Android mode, with bigger text and buttons.
  - **Drag a part from the left** into the window, and it goes where it's
    dropped. A line shows where before you let go.
  - **Click a part on the left** instead, and it goes after the part
    that's chosen, or inside it if it's a row or a column.
  - **Drag a part already in the window** somewhere else to move it, with
    whatever is in it.
  - **Click a part** to choose it. Delete takes it out, and Escape chooses
    the window itself.
- **The part chosen, at the right:**
  - its name in the code;
  - its words, or a list's or drop-down's items (`a, b, c`);
  - what's called when it's used: "When clicked" for a button. A new
    button is given `button1_clicked`. Type another name and press Enter
    to change it. **Go to it** shows that method in your code.
  - a canvas's or slider's size or range;
  - Move up, Move down and Delete;
  - for Tabs, Add a page.

  Choose the window itself to set its object's name, its title and its size.
- **The code, under that:**
  - **Your code** is yours to write. Its window object has a marked line
    where the Development Center's part goes. Each part's handler is made
    there for you, empty, the first time it's needed, and you fill it in.
  - **Built for you** is what the Development Center writes from the
    window: the parts' fields and a `build_parts` method that makes them.
    It's written again each time the window changes, so it isn't edited
    by hand.
  - **Output** is what Run and Build say.
- **The bar along the top:**
  - Desktop or Android;
  - New, Open and Save (Ctrl+N, Ctrl+O, Ctrl+S);
  - **Run** (F5) runs the program. In Android mode it runs at a phone's
    size, on the computer.
  - **Build** makes the program. In Android mode, **Build apk** makes the
    app, which needs Cabby's Android tools.

The file it saves is the program itself, ready for `cabby` to run. The
Development Center's part is kept between two marked lines, with the
window's design on a `// cdc:` line, so the file opens again with its
parts. A Cabby file it didn't make opens as code only, with the marker
put after its first object's line.

## Building

Needs Cabby 1.121.0 or newer.

```sh
make            # cdc
make test       # its tests: its window run by a script, and the program it makes run
sudo make install
```

## Still to come

This is the first version, built one way (the window makes the code).
Next:

- the code read back into the window (two way);
- more parts: images, number boxes, tables, and Cabpatch's cards and
  switches;
- copy and paste of parts;
- undo.

Made by Thomas Paul Whalan, with Cabby.
