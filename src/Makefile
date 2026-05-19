.RECIPEPREFIX = +
# ---------------------------------------------------------------------------
#   Makefile
# ---------------------------------------------------------------------------

#   all - tests and distribution
#   tests - for development test purposes
#   readme - to make content for README.md
#   exp - exploratory code

#   local - uses ~/.config/yazi/keymap.toml
#   default - uses a copy keymap.toml in this directory, the default shipped with yazi.

# ---------------------------------------------------------------------------

# Keymap_Source = /home/wrw/Dropbox/Config/yazi/keymap.toml

Keymap_Source_Local = ~/.config/yazi/keymap.toml
Keymap_Source_Default = ./keymap-default.toml
Keymap = Keymap.temp.toml                       # this contains one of the two above

Typst_Source = Bills-Yazi-Cheat-Sheet.typ   # Output of parse_keymap.py, input to typst.
ORoot =  Bills-Yazi-Cheat-Sheet

# ---------------------------------------------------------------------------

all_local: local tests_local readme dist dist-auto-fit               

tests_local: local one booklet a4 poster split

all_default: default tests_default readme dist dist-auto-fit

tests_default: default one booklet a4 poster split

default:
+ cp $(Keymap_Source_Default) $(Keymap)
+ parse_keymap.py -k $(Keymap) -f $(Keymap_Source_Default)

local:
+ cp $(Keymap_Source_Local) $(Keymap)
+ parse_keymap.py -k $(Keymap) -f $(Keymap_Source_Local)

# $(Typst_Source): $(Keymap)
# + parse_keymap.py -k $(Keymap)

one: $(Typst_Source)
+ typst compile --input orientation=landscape --input theme=dark $(Typst_Source) --input show-toc=true Test-letter.pdf

booklet: $(Typst_Source)
+ typst compile --input debug=false --input pagesize=booklet --input show-index=false --input show-toc=true $(Typst_Source) Test-booklet.pdf
+ booklet-impose.py Test-booklet.pdf Test-booklet-print.pdf

a4: $(Typst_Source)
+ typst compile --input pagesize=a4 --input orientation=landscape --input theme=dark $(Typst_Source) Test-a4.pdf

poster: $(Typst_Source)
+ typst compile --input debug=false --input pagesize=poster --input orientation=landscape --input theme=dark --input show-breaks=false --input show-index=false $(Typst_Source) Test-poster.pdf

split:
+ pdfposter -m 11x8.5in -p 33x17in Test-poster.pdf Test-poster-print.pdf

readme:
+ magick Test-poster.pdf -resize 35% -density 300 ../Images/poster.jpg

keymap-example:
+ cp $(Keymap_Source_Local) wrw-keymap.toml

# ------------------------------------------------------

dist: local
+ Build-Fixed.fish

dist-auto-fit: local
+ Build-Auto-Fit.py --sample-poster

# ------------------------------------------------------

exp: $(Typst_Source)
+ typst compile --input mx=.4 --input my=.4 --input no-binding=true --input font-scale=1.0 --input width=4.25 --input height=5.5 --input show-index=false $(Typst_Source) Exp.pdf
+ booklet-impose.py Exp.pdf Exp-print.pdf

# ---------------------------------------------------------------------------

