#!/bin/sh
# The Cabby Development Center's tests, its window run by a script with
# no screen: parts clicked in from the palette (a label, a row, two
# buttons in the row), a text box dragged into the window, a part moved,
# a button's handler gone to in the code, saved; the file it made checked,
# compiled and run (its button clicked); opened again, its parts back;
# and in Android mode, saved as a phone's.
#
#   tests/run.sh ./cdc [where-to-put-the-pictures]
set -u
EXE=${1:-./cdc}
case $EXE in /*) ;; *) EXE=$PWD/$EXE ;; esac
SHOTS=${2:-}
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
fails=0
fail() { echo "FAIL: $*"; [ -f "$WORK/out" ] && { echo "--- what it said"; cat "$WORK/out"; }; fails=$((fails + 1)); }
ok() { echo "ok   $*"; }
shot() { [ -n "$SHOTS" ] && echo "shot $SHOTS/$1.png;" || true; }
said() { grep -qF -- "$1" "$WORK/out"; }
export CDC_TELL=1 LANG=C.UTF-8 SDL_VIDEO_DRIVER=${SDL_VIDEO_DRIVER:-offscreen} HOME="$WORK/home"
mkdir -p "$HOME"
APP=$WORK/practice.cby

# (the palette's rows, on the board: a label, a button, a text box; a row)
LABEL="60 55"; BUTTON="60 93"; BOX="60 135"; ROW="60 470"
click() { echo "press 1 $1; release 1 $1;"; }

CABBY_GUI_SCRIPT="wait 100; $(click "$LABEL") $(click "$ROW") $(click "$BUTTON") $(click "$BUTTON") wait 50; press 1 $BOX; drag 1 200 135; drag 1 520 600; release 1 520 600; wait 50; $(click "420 210") $(shot desktop) click Go to it; wait 50; shortcut Ctrl+S; pick $APP; wait 50; close" "$EXE" >"$WORK/out" 2>&1 || fail "it ran"
said "added Label1 (label) at 0, depth 0" || fail "a label clicked in"
said "added Row1 (row) at 1, depth 0" || fail "a row clicked in, after the label"
said "added Button1 (button) at 2, depth 1" && said "added Button2 (button) at 3, depth 1" || fail "two buttons clicked in: in the row (it was chosen)"
said "added Box1 (entry) at 4, depth 0" || fail "a text box dragged into the window, under the row"
said "gone to button2_clicked at" || fail "Go to it: the button's handler, in the code"
said "saved $APP" || fail "saved"
ok "parts clicked in and dragged in, a handler gone to, saved"

grep -qF "gui.row Row1 = add_row" "$APP" && grep -qF "Button1 = Row1.add_button \"Click me\"" "$APP" || fail "the row, and its buttons in it, in the code"
grep -qF "Button2.on_click button2_clicked" "$APP" && grep -qF "	void button2_clicked {" "$APP" || fail "a button's handler: given it, and its method made"
grep -qF "	// cdc: {" "$APP" || fail "the design kept in the file"
cabby --check "$APP" >"$WORK/out" 2>&1 || fail "the file it made: checked by cabby"
cabby --style "$APP" >"$WORK/out" 2>&1 || fail "the file it made: in Cabby's style"
cabby -c "$APP" -o "$WORK/practice" >"$WORK/out" 2>&1 || fail "the file it made: compiled"
CABBY_GUI_SCRIPT="click Click me; type 1 hello; close" "$WORK/practice" >"$WORK/out" 2>&1 || fail "the program it made: run, its button clicked"
ok "the file it made: the row and its buttons, a handler, checked, compiled and run"

# opened again: its parts back; one moved (Box1 dragged above the label)
CABBY_GUI_SCRIPT="wait 100; press 1 520 255; drag 1 520 240; drag 1 520 168; release 1 520 168; wait 50; close" "$EXE" "$APP" >"$WORK/out" 2>&1 || fail "opened again"
said "opened $APP: 5 parts" || fail "opened again: its five parts"
said "moved Box1 to 0" || fail "a part dragged above another: moved there"
ok "opened again, its parts back; one moved"

# Android: the phone's frame, saved as a phone's
CABBY_GUI_SCRIPT="wait 100; choose 1 Android; $(click "$BUTTON") wait 50; $(shot android) shortcut Ctrl+S; wait 50; close" "$EXE" "$APP" >"$WORK/out" 2>&1 || fail "Android mode"
grep -qF '"phone":true' "$APP" || fail "saved as a phone's"
ok "Android mode: saved as a phone's"

[ "$fails" = 0 ] || { echo "$fails failed"; exit 1; }
echo "all passed"
