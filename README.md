# Tcl/Tk with X11

`brew install gmerlino/tcl-tk/tcl-tk-x11`

This tap builds Tcl/Tk 9.1 with the X11 backend, including Xft font rendering.
The formula is keg-only so it can coexist with Homebrew core's Aqua Tcl/Tk.
The former `tcl-tk --with-x11` formula is replaced by `tcl-tk-x11`;
X11 is now always enabled. Install the new name explicitly: no automatic
rename is registered because `tcl-tk` also names the independent core formula. Core's Tcl/Tk remains the choice for Aqua apps.

On macOS, install and start XQuartz to display windows:

```sh
brew install --cask xquartz
/opt/homebrew/opt/tcl-tk-x11/bin/wish
```

The formula includes Tcl's bundled packages, Tk, Critcl, Tcllib and Itk.
TclTLS is maintained separately in Homebrew core; it is not bundled here.
The Homebrew test checks Tcl and links a Tk client without requiring a display:

```sh
brew test gmerlino/tcl-tk/tcl-tk-x11
```

The X11/Itk integration test requires a running XQuartz (or Xvfb) and `DISPLAY`:

```sh
/opt/homebrew/opt/tcl-tk-x11/bin/tclsh tests/x11-smoke.tcl
```
