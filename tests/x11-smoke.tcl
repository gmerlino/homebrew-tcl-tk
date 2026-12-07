package require Tk
package require Itcl
package require Itk
if {[tk windowingsystem] ne "x11"} {error "Expected X11"}
itcl::class Smoke {
  inherit itk::Toplevel
  constructor {args} {
    itk_component add button {button $itk_interior.button -text "X11 OK"}
    eval itk_initialize $args
  }
}
set obj [Smoke .smoke]
if {[[$obj component button] cget -text] ne "X11 OK"} {error "Itk widget failed"}
update
puts "TCL_TK_X11_OK [info patchlevel] [package require Tk] [package require Itk]"
exit 0
