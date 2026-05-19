#!/usr/bin/env python3
# ------------------------------------------------------------------------------------------
#   Parse a yazi keymap.toml file and emit a CSV with columns:
#       section, on, comment, desc

#   Rules:
#     - Section headers like [mgr] set the current section.
#     - Comment lines (# ...) update the current comment label, except:
#         * Lines matching # { on = ... are commented-out entries, skipped entirely.
#         * Separator lines (--- ...), WRW notes, and /// notes are skipped.
#     - Multi-line entries are joined before parsing.
#     - 'on' values that are TOML arrays are joined with spaces: ["g","g"] -> "g g".

#   WRW 13-May-2026 - Accumulate full page before outputting anything so can combine
#      section and sub-section when build typst output.

# ------------------------------------------------------------------------------------------

import sys
import re
import csv
import copy
from pathlib import Path

# ------------------------------------------------------------------------------------------

# IPath  = Path('/home/wrw/Dropbox/Config/yazi/keymap.toml')

IPath = Path( '~/.config/yazi/keymap.toml' )
Default_IPath  = Path('./keymap-default.toml')
OPath = Path('./Bills-Yazi-Cheat-Sheet.typ')

#   RE Patterns

RE_SECTION          = re.compile(r'^\[(\w+)\]$')
RE_COMMENT_ONLY     = re.compile(r'^#')
RE_COMMENTED_ENTRY  = re.compile(r'^#\s*\{')
RE_ON               = re.compile(r'\bon\s*=\s*(\[[^\]]*\]|"[^"]*")')
RE_DESC             = re.compile(r'\bdesc\s*=\s*"([^"]*)"')
RE_CTRL_CMD         = re.compile( r'\<(.{1})-(.*)\>' )

# ------------------------------------------------------------------------------------------
#   NOTE: escape all "{" and "}" as "{{" and "}}" in front_matter
#   No, removed {INPUT}, now substitute input file name.

front_matter = """
#import "Bills-Cheat-Sheet-Utils.typ": *
#show: template

// =================================================================================
//  Begin front matter
// ---------------------------------------------------------------------------------
//  - Distributed at: \
//  #link( "https://helix.wrwetzel.com")[https://cheat.wrwetzel.com]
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
Sub-section and sub-sub-section names are introduced by comments (\\#, \\#\\# respectively) and can be anything you choose.
Comments starting with three slashes or visual separator
lines of dashes are ignored.  You can rearrange your _keymap.toml_ file for your
preferred organization by sub-section and sub-sub-section but you must keep the reserved words for sections.
Navigation keys (_\\<Up\\>_, _\\<Down\\>_, etc.) are not shown when redundant with letter commands (_k_, _j_, etc.).
]

== Metadata

#Comment[
- Document version: 1.0.1-beta, #today.display( "[day]-[month repr:short]-[year]" )
- Based on #link( "https://github.com/sxyazi/yazi" )[Yazi version: 26.1.22]
- Built with #link( "https://typst.app/" )[Typst version: #sys.version]
- Keymap source: <INPUT>
- Distributed at: \
  #link("https://github.com/wrwetzel/Yazi-Cheat-Sheet")[https://github.com/wrwetzel/Yazi-Cheat-Sheet]
- \\u{00a9} 2026 Bill Wetzel - Licensed under CC BY 4.0 \
  #link( "https://creativecommons.org/licenses/by/4.0/" )[https://creativecommons.org/licenses/by/4.0/]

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

"""     # END front_matter

#  --------------------------------------------------------------------------------

back_matter = """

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

"""     # END back_matter

#  --------------------------------------------------------------------------------

def parse_on(raw: str) -> str:
    """Convert on value (string or TOML array) to display string."""
    raw = raw.strip()
    if raw.startswith('['):
        return ''.join(re.findall(r'"([^"]*)"', raw))
    m = re.search(r'"([^"]*)"', raw)
    return m.group(1) if m else raw

#  --------------------------------------------------------------------------------

def is_skippable_comment( text: str) -> bool:

    """Return True for separator lines, WRW notes, and /// notes."""
    return (
        re.match(r'^-+$', text)         # Separator line
        or text.startswith('WRW')
        or text.startswith('///')
    )

#  --------------------------------------------------------------------------------
#   Convert <C-x> to Ctrl-x, <A-x> to Alt-x, <S-x> to Shift-x
#   Replace "-" and "_" with something more visible.
#   Surrouond non-printing in angle brackets.

def convert_cas( cmd ):
    m = RE_CTRL_CMD.match( cmd )
    if m:
        c = m.group( 1 )
        t = m.group( 2 )

        t = fix_minus_under( t )
        t = fix_non_printing( t )

        if c == 'C':
            return f"Ctrl-{t}"
        elif c == 'A':
            return f"Alt-{t}"
        elif c == 'S':
            return f"Shift-{t}"
        else:
            print( f"ERROR: Unexpected character '{c}' in command {cmd}" )

    return cmd

#  --------------------------------------------------------------------------------
#   Shorten non-printing characters for better page fit.
#   Surround with angle brackets.

def fix_non_printing( cmd ):
    if cmd in ["PageUp", "PageDown", "Enter", "Backspace", "Delete", "Up", "Down", "Left", "Right", "Esc", "Tab" ]:
        cmd = cmd.replace( "PageUp", "PgUp" )
        cmd = cmd.replace( "PageDown", "PgDown" )
        cmd = cmd.replace( "Backspace", "Bksp" )
        cmd = cmd.replace( "Delete", "Del" )
        return f"<{cmd}>"
    else:
        return cmd

#  --------------------------------------------------------------------------------

def fix_minus_under( cmd ):
    if cmd == '-':
        return "<minus>"
    elif cmd == '_':
        return "<under>"
    else:
        return cmd

#  --------------------------------------------------------------------------------

def fix_space( cmd ):
    return cmd.replace( '<Space>', '<space>' )

#  --------------------------------------------------------------------------------

def fix_comma( cmd ):
    return cmd.replace( ',', '<comma>' )        # Later reversed by typst code

#  --------------------------------------------------------------------------------

def parse(fd, keymap: Path) -> list[list[str]]:
    in_content = False          # Don't parse anything until find first [Section]
    cnt_section = 0
    cnt_sub_section = 0
    cnt_sub_sub_section = 0
    cnt_command = 0
    # i = 0

    section_stack = []
    cmd_stack = []

    lines = keymap.read_text().splitlines()

    # -------------------------------------------------------------------

    it_lines = iter( lines )
    for raw in it_lines:
        s = raw.strip()

        # -------------------------------------------------------------------
        # Section header

        m = RE_SECTION.match(s)
        if m:
            cnt_section += 1
            in_content = True
            header = "="
            if cmd_stack:
                section_stack[ -1 ][ 'Content' ] = copy.deepcopy( cmd_stack )

            section = m.group(1)
            section_stack.append( { 'Header' : header, 'Section' : section, 'Content' : None  } )
            cmd_stack = []

            continue

        # -------------------------------------------------------------------
        # Commented-out entry: skip entirely

        if RE_COMMENTED_ENTRY.match(s):
            continue

        # -------------------------------------------------------------------
        # Regular comment: might be sub-section or sub-sub-section header.

        if RE_COMMENT_ONLY.match(s):
            if not in_content:
                continue

            if cmd_stack:
                section_stack[ -1 ][ 'Content' ] = copy.deepcopy( cmd_stack )

            if s.startswith( '##' ):
                header = "==="
                cnt_sub_sub_section += 1
            else:
                header = "=="
                cnt_sub_section += 1

            section = re.sub(r'^#+\s*', '', s).strip()             # Remove # and all spaces up to start of comment
            if section and not is_skippable_comment( section ):
                section_stack.append( { 'Header' : header, 'Section' : section, 'Content' : None  } )
                cmd_stack = []

            continue

        # -------------------------------------------------------------------
        # Keymap entry starting with {
        # Collect continuation lines until the entry closes with }

        if s.startswith('{'):
            parts = [s]
            while '}' not in parts[-1]:
                parts.append( next( it_lines, None ).strip() )
            entry = ' '.join(parts)

            on_m   = RE_ON.search(entry)
            desc_m = RE_DESC.search(entry)
            if on_m and desc_m:
                cnt_command += 1
                cmd = parse_on(on_m.group(1))
                cmd = convert_cas( cmd )
                cmd = fix_minus_under( cmd )
                cmd = fix_space( cmd )
                cmd = fix_comma( cmd )
                defi = desc_m.group(1)

                cmd_stack.append( { 'Cmd' : cmd, 'Def' : defi } )

            continue

    # ------------------------
    # END while i < len(lines):

    # -------------------------------------------------------------------
    #   Include last group of commands

    if cmd_stack:           
        section_stack[ -1 ][ 'Content' ] = copy.deepcopy( cmd_stack )

    # ---------------------------------------------------------------------------
    #   Build typst output

    suppress_next_block = False
    for t in section_stack:

        if not t[ 'Content' ]:                              # Lone section without content, merge block with next.
            fd.write( "#block(breakable: false)[\n" )
            fd.write( f"{t['Header']} {t['Section']}\n" )
            suppress_next_block = True

        else:
            if not suppress_next_block:
                fd.write( "#block(breakable: false)[\n" )

            suppress_next_block = False
            fd.write( f"{t['Header']} {t['Section']}\n" )
            fd.write( '#Proc( "\n' )
            for c in t[ 'Content' ]:
                fd.write( f"{c['Cmd']} - {c['Def']}\n" )
            fd.write( f'")\n // END proc()\n' )
            fd.write( "] // END block\n\n" )                # Content block always closed

    # ---------------------------------------------------------------------------

    print( f"Processed {len(lines)} lines of input, {cnt_section} sections, {cnt_sub_section} sub-sections, {cnt_sub_sub_section} sub-sub_sections, {cnt_command} commands." )

# ------------------------------------------------------------------------------------------

def do_main():
    me = sys.argv.pop(0)             # Remove command name
    ok = False
    keymap = None
    keymap_name = "<missing>"

    while len( sys.argv ):
        arg = sys.argv.pop(0)        # Fetch option

        if arg == "-k":
            keymap = Path( sys.argv.pop(0) )
            ok = True

        if arg == "-f":
            keymap_name = sys.argv.pop(0)
            ok = True

    # if not ok and not keymap:
    #     usage = f"{me}: -k <keymap file>"
    #     print( usage )
    #     sys.exit(1)

    if not keymap:
        keymap = Default_IPath

    OPath.parent.mkdir(parents=True, exist_ok=True)
    with OPath.open('w', newline='', encoding='utf-8') as fd:
        t = front_matter.replace( '<INPUT>', keymap_name )
        fd.write( t )
        parse( fd, keymap )
        fd.write( back_matter )

# ------------------------------------------------------------------------------------------

if __name__ == '__main__':
    do_main()

# ------------------------------------------------------------------------------------------
