
#import "Bills-Cheat-Sheet-Utils.typ": *
#show: template

// =================================================================================
//  Begin front matter
// ---------------------------------------------------------------------------------
//  - Distributed at: //  #link( "https://helix.wrwetzel.com")[https://cheat.wrwetzel.com]
//      Not yet at my site, maybe never, as just Github appears fine.

#title[ Yazi Cheat Sheet]
// #title[ #box( image("Images/yazi-logo.svg", width: .6em) ) #h(.2em) Yazi Cheat Sheet]

#block(breakable: false)[
= Introduction
#Comment[
This cheat sheet generated automatically by _parse_keymap.py_ from your
_keymap.toml_ file or a local keymap file.  The organization of
the sections hierarchy follows the organization of the
keymap file.  Section names _mgr_, _tasks_, _spot_, etc. are taken from
the content of square brackets are are reserved words specific to _yazi_.
Sub-section and sub-sub-section names are introduced by comments (\#, \#\# respectively) and can be anything you choose.
Comments starting with three slashes or visual separator
lines of dashes are ignored.  You can rearrange your _keymap.toml_ file for your
preferred organization by sub-section and sub-sub-section but you must keep the reserved words for sections.
Navigation keys (_\<Up\>_, _\<Down\>_, etc.) are not shown when redundant with letter commands (_k_, _j_, etc.).
]

== Metadata

#Comment[
- Document version: 1.0.1-beta, #today.display( "[day]-[month repr:short]-[year]" )
- Based on #link( "https://github.com/sxyazi/yazi" )[Yazi version: 26.1.22]
- Built with #link( "https://typst.app/" )[Typst version: #sys.version]
- Keymap source: /home/wrw/.config/yazi/keymap.toml
- Distributed at:   #link("https://github.com/wrwetzel/Yazi-Cheat-Sheet")[https://github.com/wrwetzel/Yazi-Cheat-Sheet]
- \u{00a9} 2026 Bill Wetzel - Licensed under CC BY 4.0   #link( "https://creativecommons.org/licenses/by/4.0/" )[https://creativecommons.org/licenses/by/4.0/]

//  For debugging only, causes overflow on "poster" size, resolved, keep for future work.

#if Debug_Flag {
    box( context {
      let L = page_layout.get()
      let column_width_em = measure( text( font: ft_command, size: sz_command, weight: "bold" )[M]).width * arg_column_width_em
      set text( fill: colors.fg_color )
      [
    -   *Page*
        Reported Width: _ #calc.round( page.width.inches(), digits: 2)in, _
        Reported Height: _ #calc.round( page.height.inches(), digits: 2)in, _

    -   *Options:*
        Theme: _#theme,_
        Pagesize: _#pagesize,_
        Orientation: _#orientation,_
        Breaks: _#repr(do_breaks),_
        Index: _#repr(do_toc),_
        Arg_column_width: #arg_column_width_em em,
    -   *Fonts:*
        Font_scale: _#calc.round( arg_font_scale, digits: 3), _
        Heading: _#repr( sz_heading ),_
        Comment: _#repr(sz_comment),_
        Cmd: _#repr(sz_command),_
        Def: _#repr(sz_command_def),_
        Toc: _#repr(sz_toc) _

    -   *Layout:*
        Columns: _#L.cols (#L.source), _
        Column_width: _#calc.round( column_width_em.inches(), digits: 2)in _
        Gutter: _#calc.round( L.gutter.inches(), digits: 2)in (#L.source), _
    ] // END text()
    
    }   // END context {}
    )   // END #box()
} // END if Debug_Flag
]   // end #Comment[]
]   // end #block()

// ---------------------------------------------------------------------------------
//  TOC here is only for booklet

#if do_toc and pagesize == "booklet" {
    if do_breaks {
        pagebreak()
    }
    set page( columns: 2 )
    //  Simple TOC that uses existing column layout
    text(font: ft_toc, size: sz_toc, fill: colors.fg_color )[
        #outline()
    ]

    if do_breaks {
        pagebreak()
    }
}

// ---------------------------------------------------------------------------------
/*
Synonyms are separated by commas.
Related commands are separated by slashes.
The separators are never part of the command though commands may include a dash, comma, or slash.
*/

#block(breakable: false)[
#show raw: it => text(font: ft_command, weight: "bold", size: sz_command )[#it.text]
== Typographic Conventions
#Comment[
- `Ctrl-c` - Ctrl and c key pressed simultaneous.
- Some Alt and Ctrl characters may conflict with terminal capture and require terminal configuration change.
- #ch_spacec is space followed by the character c.
- Metavars `<folder>` represent user input. The angle-brackets are not part of the input.
- #ch_space, `<minus>`, and `<under>` used for clarity.
-  `<Enter>`, `<Del>`, `<Bksp>`, etc. used for non-printing characters.
- Commands are separated from definitions by a dash.
  The separator is never part of the command though commands may include a dash.
]
]

#block(breakable: false)[
== Launching
#Proc( "
yazi
yazi <folder>
yazi --help
y by shell function / alias
")
] // END block()

#block(breakable: false)[
= mgr
== Essentials
#Proc( "
q - Quit the process
Q - Quit without outputting cwd-file
Ctrl-c - Close the current tab, or quit if it's last
Ctrl-z - Suspend the process
.. - Toggle visibility of hidden files
.<comma> - Toggle visibility of comma files
<Tab> - Show hovered file metadata (spot)
./ - Drag-n-drop files to and from Yazi
")
 // END proc()
] // END block

#block(breakable: false)[
=== Visual Mode
#Proc( "
v - Enter visual mode (selection mode)
V - Enter visual mode (unset mode)
<Esc> - Exit visual mode, clear selection, or cancel search
Ctrl-[ - Exit visual mode, clear selection, or cancel search
")
 // END proc()
] // END block

#block(breakable: false)[
=== Help
#Proc( "
~ - Open help
<F1> - Open help
")
 // END proc()
] // END block

#block(breakable: false)[
== Navigation
=== In Current Directory
#Proc( "
k - Previous file
j - Next file
<Up> - Previous file
<Down> - Next file
Ctrl-u - Move cursor up half page
Ctrl-d - Move cursor down half page
Ctrl-b - Move cursor up one page
Ctrl-f - Move cursor down one page
Shift-<PgUp> - Move cursor up half page
Shift-<PgDown> - Move cursor down half page
<PageUp> - Move cursor up one page
<PageDown> - Move cursor down one page
gt - Go to top
gb - Go to bottom
")
 // END proc()
] // END block

#block(breakable: false)[
=== To Adjacent Directories
#Proc( "
h - Back to the parent directory
l - Enter the child directory
<Left> - Back to the parent directory
<Right> - Enter the child directory
H - Back to prior directory
L - Forward to prior directory
")
 // END proc()
] // END block

#block(breakable: false)[
=== By Fuzzy Find
#Proc( "
z - Jump to a file/directory via fzf
Z - Jump to a directory via zoxide
")
 // END proc()
] // END block

#block(breakable: false)[
=== By Symlink
#Proc( "
.f - Follow hovered symlink
")
 // END proc()
] // END block

#block(breakable: false)[
=== By Jump
#Proc( "
gH - Go home
gc - Go ~/.config
gd - Go ~/Downloads
g<space> - Jump interactively
")
 // END proc()
] // END block

#block(breakable: false)[
=== By Jump Custom
#Proc( "
gf - Go to fish config
gR - Go to ranger config
gh - Go to helix config
gy - Go to yazi config
gl - Go to Linux notes
gm - Go to Man
grw - Go to wrwetzel.com
grs - Go to Smetana
grp - Go to Paganini
grP - Go to Porter
grg - Go to Gershwin
")
 // END proc()
] // END block

#block(breakable: false)[
== Find in Directory
#Proc( "
/ - Find forward
? - Find backwards
n - Next forward
N - Next backwards
")
 // END proc()
] // END block

#block(breakable: false)[
== Selection
#Proc( "
<space> - Toggle the current selection state
Ctrl-a - Select all files
Ctrl-r - Invert selection of all files
")
 // END proc()
] // END block

#block(breakable: false)[
== Open Selection
=== By File Type
#Proc( "
o - Open files
O - Open files interactively
<Enter> - Open files
Shift-<Enter> - Open files interactively
")
 // END proc()
] // END block

#block(breakable: false)[
=== Explicitly
#Proc( "
Ef - Open with foliate
Eo - Open with okular
Eq - Open with qgis
Ev - Open with viking
Ez - Open with zathura
Eg - Open with gimp
")
 // END proc()
] // END block

#block(breakable: false)[
== Edit Selection
#Proc( "
ee - Edit with rand
eh - Edit with helix
ek - Edit with kate
ef - Edit with featherpad
ex - Edit with xed
ec - Edit with VSCode
ev - Edit with vim
em - Edit with retext
et - Edit with typora
eT - Edit with thonny
ep - Edit with pycharm
es - Edit with spyder
")
 // END proc()
] // END block

#block(breakable: false)[
== Copy / Cut / Paste
=== Yank
#Proc( "
y - Yank selected files (copy)
x - Yank selected files (cut)
")
 // END proc()
] // END block

#block(breakable: false)[
=== Paste
#Proc( "
p - Paste yanked files
P - Paste yanked files (overwrite if the destination exists)
")
 // END proc()
] // END block

#block(breakable: false)[
=== Cancel Yank
#Proc( "
Y - Cancel the yank status
X - Cancel the yank status
")
 // END proc()
] // END block

#block(breakable: false)[
== File Operations
#Proc( "
a - Create a file (end with / for directories)
r - Rename selection (with editor for multiple)
d - Delete selection to trash
D - Delete selection permanently
cm - Chmod selection
<minus> - Symlink the absolute path of yanked files
<under> - Symlink the relative path of yanked files
Ctrl-<minus> - Hardlink yanked files
R - Copy files using rsync (remember target)
")
 // END proc()
] // END block

#block(breakable: false)[
== Shell
#Proc( "
! - Open shell here
; - Run a shell command
: - Run a shell command (block until finishes)
")
 // END proc()
] // END block

#block(breakable: false)[
== Search
#Proc( "
s - Search files by name via fd
S - Search files by content via ripgrep
Ctrl-s - Cancel the ongoing search
")
 // END proc()
] // END block

#block(breakable: false)[
== Filter Visible
#Proc( "
f - Filter files
")
 // END proc()
] // END block

#block(breakable: false)[
== Show File Metadata
#Proc( "
ms - Size
mp - Permissions
mb - Btime
mm - Mtime
mo - Owner
mn - None
")
 // END proc()
] // END block

#block(breakable: false)[
== Copy to System Clipboard
#Proc( "
Cc - File path
Cd - Current directory path
Cf - Filename
Cn - Filename without extension
")
 // END proc()
] // END block

#block(breakable: false)[
== Sort Directory
#Proc( "
<comma>m - Sort by modified time
<comma>M - Sort by modified time (reverse)
<comma>b - Sort by birth time
<comma>B - Sort by birth time (reverse)
<comma>e - Sort by extension
<comma>E - Sort by extension (reverse)
<comma>a - Sort alphabetically
<comma>A - Sort alphabetically (reverse)
<comma>n - Sort naturally
<comma>N - Sort naturally (reverse)
<comma>s - Sort by size
<comma>S - Sort by size (reverse)
<comma>r - Sort randomly
")
 // END proc()
] // END block

#block(breakable: false)[
== Bookmarks
#Proc( "
Gj - Jump bookmark by key
Gf - Direct fuzzy search for bookmarks
GF - Jump bookmark by fzf
")
 // END proc()
] // END block

#block(breakable: false)[
=== Add Permanent
#Proc( "
Gs - Add bookmark (current directory)
GS - Add bookmark (hovered file/directory)
")
 // END proc()
] // END block

#block(breakable: false)[
=== Add Temporary
#Proc( "
Gt - Add temporary bookmark (current directory)
GT - Add temporary bookmark (hovered file/directory)
")
 // END proc()
] // END block

#block(breakable: false)[
=== Delete
#Proc( "
Gd - Delete bookmark by key
GD - Delete bookmarks by fzf (use TAB to select multiple)
GX - Delete all user bookmarks
")
 // END proc()
] // END block

#block(breakable: false)[
=== Rename
#Proc( "
Gr - Rename bookmark by key
GR - Rename bookmark by fzf
")
 // END proc()
] // END block

#block(breakable: false)[
== Tabs
#Proc( "
t - Create a new tab with CWD
1 - Switch to first tab
2 - Switch to second tab
3 - Switch to third tab
4 - Switch to fourth tab
5 - Switch to fifth tab
6 - Switch to sixth tab
7 - Switch to seventh tab
8 - Switch to eighth tab
9 - Switch to ninth tab
[ - Switch to previous tab
] - Switch to next tab
{ - Swap current tab with previous tab
} - Swap current tab with next tab
")
 // END proc()
] // END block

#block(breakable: false)[
== Preview Navigation
#Proc( "
K - Seek up 5 units in the preview
J - Seek down 5 units in the preview
.s - Show next previewer
")
 // END proc()
] // END block

#block(breakable: false)[
= tasks
#Proc( "
w - Show task manager
<Enter> - Inspect the task
x - Cancel the task
<Esc> - Close task manager
Ctrl-[ - Close task manager
Ctrl-c - Close task manager
w - Close task manager
k - Previous task
<Up> - Previous task
j - Next task
<Down> - Next task
")
 // END proc()
] // END block

#block(breakable: false)[
== Help
#Proc( "
~ - Open help
<F1> - Open help
")
 // END proc()
] // END block

#block(breakable: false)[
= spot
#Proc( "
<Esc> - Close the spot
Ctrl-[ - Close the spot
Ctrl-c - Close the spot
<Tab> - Close the spot
k - Previous line
<Up> - Previous line
j - Next line
<Down> - Next line
h - Swipe to previous file
<Left> - Swipe to previous file
l - Swipe to next file
<Right> - Swipe to next file
")
 // END proc()
] // END block

#block(breakable: false)[
== Copy
#Proc( "
cc - Copy selected cell
")
 // END proc()
] // END block

#block(breakable: false)[
== Help
#Proc( "
~ - Open help
<F1> - Open help
")
 // END proc()
] // END block

#block(breakable: false)[
= pick
#Proc( "
<Enter> - Submit the pick
<Esc> - Cancel pick
Ctrl-[ - Cancel pick
Ctrl-c - Cancel pick
k - Previous option
<Up> - Previous option
j - Next option
<Down> - Next option
")
 // END proc()
] // END block

#block(breakable: false)[
== Help
#Proc( "
~ - Open help
<F1> - Open help
")
 // END proc()
] // END block

#block(breakable: false)[
= input
#Proc( "
<Enter> - Submit input
Ctrl-c - Cancel input
<Esc> - Back to normal mode, or cancel input
Ctrl-[ - Back to normal mode, or cancel input
")
 // END proc()
] // END block

#block(breakable: false)[
== Mode
#Proc( "
i - Enter insert mode
I - Move to the BOL, and enter insert mode
a - Enter append mode
A - Move to the EOL, and enter append mode
v - Enter visual mode
r - Replace a single character
")
 // END proc()
] // END block

#block(breakable: false)[
== Selection
#Proc( "
V - Select from BOL to EOL
Ctrl-A - Select from EOL to BOL
Ctrl-E - Select from BOL to EOL
")
 // END proc()
] // END block

#block(breakable: false)[
== Character-wise movement
#Proc( "
h - Move back a character
l - Move forward a character
<Left> - Move back a character
<Right> - Move forward a character
Ctrl-b - Move back a character
Ctrl-f - Move forward a character
")
 // END proc()
] // END block

#block(breakable: false)[
== Word-wise movement
#Proc( "
b - Move back to the start of the current or previous word
B - Move back to the start of the current or previous WORD
w - Move forward to the start of the next word
W - Move forward to the start of the next WORD
e - Move forward to the end of the current or next word
E - Move forward to the end of the current or next WORD
Alt-b - Move back to the start of the current or previous word
Alt-f - Move forward to the end of the current or next word
Ctrl-<Left> - Move back to the start of the current or previous word
Ctrl-<Right> - Move forward to the end of the current or next word
")
 // END proc()
] // END block

#block(breakable: false)[
== Line-wise movement
#Proc( "
0 - Move to the BOL
$ - Move to the EOL
<under> - Move to the first non-whitespace character
^ - Move to the first non-whitespace character
Ctrl-a - Move to the BOL
Ctrl-e - Move to the EOL
<Home> - Move to the BOL
<End> - Move to the EOL
")
 // END proc()
] // END block

#block(breakable: false)[
== Delete
#Proc( "
<Backspace> - Delete the character before the cursor
<Delete> - Delete the character under the cursor
Ctrl-h - Delete the character before the cursor
Ctrl-d - Delete the character under the cursor
")
 // END proc()
] // END block

#block(breakable: false)[
== Kill
#Proc( "
Ctrl-u - Kill backwards to the BOL
Ctrl-k - Kill forwards to the EOL
Ctrl-w - Kill backwards to the start of the current word
Alt-d - Kill forwards to the end of the current word
Ctrl-<Bksp> - Kill backwards to the start of the current word
Ctrl-<Del> - Kill forwards to the end of the current word
")
 // END proc()
] // END block

#block(breakable: false)[
== Cut/Yank/Paste
#Proc( "
d - Cut selected characters
D - Cut until EOL
c - Cut selected characters, and enter insert mode
C - Cut until EOL, and enter insert mode
s - Cut current character, and enter insert mode
S - Cut from BOL until EOL, and enter insert mode
x - Cut current character
y - Copy selected characters
p - Paste copied characters after the cursor
P - Paste copied characters before the cursor
")
 // END proc()
] // END block

#block(breakable: false)[
== Undo/Redo/Casefy
#Proc( "
u - Undo, or lowercase if in visual mode
U - Uppercase
Ctrl-r - Redo the last operation
")
 // END proc()
] // END block

#block(breakable: false)[
== Help
#Proc( "
~ - Open help
<F1> - Open help
")
 // END proc()
] // END block

#block(breakable: false)[
= confirm
#Proc( "
y - Submit the confirm
<Enter> - Submit the confirm
n - Cancel the confirm
<Esc> - Cancel the confirm
Ctrl-[ - Cancel the confirm
Ctrl-c - Cancel the confirm
k - Previous line
<Up> - Previous line
j - Next line
<Down> - Next line
")
 // END proc()
] // END block

#block(breakable: false)[
== Help
#Proc( "
~ - Open help
<F1> - Open help
")
 // END proc()
] // END block

#block(breakable: false)[
= cmp
#Proc( "
<Tab> - Submit the completion
<Enter> - Complete and submit the input
Ctrl-c - Cancel completion
Alt-k - Previous item
<Up> - Previous item
Ctrl-p - Previous item
Alt-j - Next item
<Down> - Next item
Ctrl-n - Next item
")
 // END proc()
] // END block

#block(breakable: false)[
== Help
#Proc( "
~ - Open help
<F1> - Open help
")
 // END proc()
] // END block

#block(breakable: false)[
= help
#Proc( "
<Esc> - Clear the filter, or hide the help
Ctrl-[ - Clear the filter, or hide the help
Ctrl-c - Hide the help
")
 // END proc()
] // END block

#block(breakable: false)[
== Navigation
#Proc( "
k - Previous line
<Up> - Previous line
j - Next line
<Down> - Next line
")
 // END proc()
] // END block

#block(breakable: false)[
== Filtering
#Proc( "
f - Filter help items
")
 // END proc()
] // END block



#if do_index {
    if do_breaks {
        pagebreak()
    }
    [= Command Index]
    show_index()
}

#if do_toc and pagesize != "booklet" {
    if do_breaks {
        pagebreak()
    }
    //  Simple TOC that uses existing column layout
    text(font: ft_toc, size: sz_toc, fill: colors.fg_color )[
        #outline()
    ]
}

// ---------------------------------------------------------
/*  
    //  Three-column TOC layout, may make sense at top of sheet for reading on screen.
    //  Keep for later exploration.

    #pagebreak()
    #place(
      top + center,
      scope: "parent",
      float: true,
      clearance: 1em,   // space between TOC and body text below

      // layout() now sees full page width (minus margins)

      std.layout(size => context {
            let num-cols  = 3
            let col-gutter = 10pt

            let col-width = (size.width - col-gutter * (num-cols - 1)) / num-cols

            let toc-content = [
                #text(font: ft_toc, size: sz_toc, fill: colors.fg_color )[
                    #outline()
                ]
            ]

            let min-height = measure(
              block(width: col-width, toc-content)
            ).height / num-cols

            block(
              width: size.width,
              height: min-height,
              columns(num-cols, gutter: col-gutter, toc-content)
            )
        })
    )
*/

