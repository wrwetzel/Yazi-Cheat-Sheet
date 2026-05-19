# ![Reduced logo](Images/yazi-logo-64.png) Custom Yazi Cheat Sheet Builder

Here is a tool for building a custom Yazi cheat sheet from your *keymap.toml* file
and examples in several formats based on my own *keymap.toml* file.

This started out as an sequel to my
[Helix Cheat Sheet](https://github.com/wrwetzel/Helix-Cheat-Sheet) based on the default *keymap.toml*
file shipped with Yazi. It quickly realized that approach was not useful, that I had significantly modified
my *keymap.toml* file to my own preferences and others will certainly do likewise though with their own *keymap.toml*,
not mine. That
led to a tool to build a custom cheat sheet from your own *keymap.toml* file, which is obtained from ```~/yazi/keymap.toml```.

It is distributed with my *keymap.toml* file as an example and cheat sheets built from it in several formats.

* us-letter and a4 sizes, portrait and landscape, and dark and light themes.
* 2x3-letter-sized poster, portrait and landscape, dark and light, single large page or print-ready on multiple us-letter sized pages to tape together.
* 1/4-letter-sized booklet, light and dark, print-ready on us-letter sized pages to cut, stack, and fold.
* a1 - a4, ansi-a - ansi-e, poster, us-legal, us-letter, landscape, dark, as samples of one-page auto-fit.

Light is best for printing unless you want to waste a lot of printer ink
or toner.  I like dark for reading on screen.

The layout dimensions were tweaked to align the non-auto-fit landscape
poster horizontal split boundaries with column gutters.  This is not
possible for the vertical split boundaries and neither split boundaries of
the portrait poster.

Additionally, by building with a provided Python program or compiling the
cheat-sheet source with *Typst*, you can set it in:

* Any pagesize supported by *Typst*.
* An arbitrary size described by command-line options.

I'm keeping this as *beta* for the time being pending reports of errors in the content.

## Download
### Selected Common Formats
* [US-Letter-portrait-light](dist/Bills-Helix-Cheat-Sheet_us-letter_portrait_light.pdf)
* [Poster-landscape-light, for print](dist/Bills-Helix-Cheat-Sheet_poster_landscape_light-split.pdf)
* [Booklet-light, for print](dist/Bills-Helix-Cheat-Sheet_booklet_portrait_light-print.pdf)
### All Common Formats
* [Distribution](dist)
### Sample Auto-Fit Formats
* [Distribution](dist-auto-fit)

### My keymap.toml
* [keymap.toml](src/wrw-keymap.toml)

![Reduced dark poster](Images/poster.jpg)

With an apology to non-US users, the *poster* and *booklet* sizes are based on us-letter sized sheets.
If us-letter paper is not available it is left as an exercise for the reader to tweak the source code
to your favorite paper width and height. 
See *std_width* and *std_height* constants near the top of the source.
I have no plans to expose them as command-line options.

**Editorial** -
I find the *booklet* format to be the most useful, more convenient that thumbing through
a bunch of letter-sized sheets, and far more convenient than getting up to look at a poster
on a wall. I suspect that is what I wanted all along - it just took a while to realize that.

## Section Headings
Section headings are extracted from the *keymap.toml* layers and comments. Layers include *[mgr]*, *[tasks]*,
*[spot]* and several more. These map to Typst headings as follows:

| Item | Typst |
| --- | --- |
| [layer\] | Heading 1 | 
| \# Comment | Heading 2 | 
| \#\# Comment | Heading 3 | 
| \# /// comment | ignored | 
| \# ----------- | ignored | 

Comments starting with (after the # sign) three slashes or a line of dashes are ignored.

## Rebuilding
The source for this is `Bills-Yazi-Cheat-Sheet.typ`, which imports `Bills-Cheat-Sheet-Utils.typ`.
The following is applicable to *Linux*,
the environment in which it was developed.  It will likely be similar for
*MacOS* and a bit different for *Windows*.

### Requirements
You will need *typst* and *Adobe Caslon Pro*, *Roboto Mono*,
and *Zilla Slab* fonts to compile.  All fonts, font sizes, and page dimensions are
specified near the top of `Bills-Cheat-Sheet-Utils.typ` where they can be changed should your
opinion on appearance differs from mine. Additional requirements for building
with *make* are included below.

### Run Typst Directly

```
typst compile <options> Bills-Yazi-Cheat-Sheet.typ <ofile>

<options>:                 
    --input pagesize=us-letter / a4 / poster / booklet / <any supported by typst>
    --input theme=light / dark
    --input orientation=portrait / landscape
    --input show-breaks=true / false            true: include page breaks before index and toc, set false for posters if including index or toc
    --input show-index=true / false             true: include index, usually false for posters
    --input show-toc=false / true               true: include table of contents, usually false
    --input col-width=60                        column width in em, used by Build-Poster.py for auto-fit
    --input font-scale=1.0                      scale for all fonts, used by Build-Poster.py for auto-fit
    --input fit=false / true                    also compute layout for us-letter, a4, poster, booklet
    --input width=0.0                           set custom page width, default use pagesize
    --input height=0.0                          set custom page height, default use pagesize
    --input mx=.5                               set custom page left & right margin, for custom page size
    --input my=.5                               set custom page top & bottom margin, for custom page size
    --input col_count=0                         set custom column count, for custom page size
    --input no-binding=false                    true: suppress alternating margin widths, not applicable to poster, booklet
    --input debug=false / true                  true: include layout information in Introduction
```
The pagesize of us-letter, a4, poster, and booklet are treated as special cases and use hand-tuned layout parameters.
Suppress this with *fit=false* to use computed layout as for all other sizes.

The poster size is based on six *us-letter* size pages.

|orientation| width | height | columns |
|---|---|---|---|
| portrait | 8.5 * 2 | 11 * 3 | 3 |
| landscape | 11 * 3 | 8.5 * 2 | 6 |

If width and height are both specified the values are used as a custom page size, the pagesize option is ignored,
and mx, my, and col_count options are used.

See *Makefile* for examples of running *typst* and option use.

The default option is the first following the equal sign.

### Split Poster Directly
In addition you will need *pdfposter*. Here are a couple of examples.
```
pdfposter -m 8.5x11in -p 17x33in Test-poster.pdf Test-poster-print.pdf     # portrait
pdfposter -m 11x8.5in -p 33x17in Test-poster.pdf Test-poster-print.pdf     # landscape
```

### Impose Booklet Directly
The *booklet-impose.py* program is included in the *src* folder.
It requires Python and the Python *pymupdf* (*python-pymupdf* in some distributions) package.
```
booklet-impose.py Test-booklet.pdf Test-booklet-print.pdf
```

### Build using Build-Auto-Fit.py
This is used in the Makefile for building the sample posters in the dist-auto-fit folder.
Run it manually to fit to any *Typst* supported page size.
It is not particularly robust or friendly to bogus options.

```
Build-Auto-Fit.py <options>

<options>
    --odir <odir> - send results to <odir>, default ../dist-auto-fit
    --poster <size> - build one poster of Typst supported pagesize <size>
    --multi <size> <count> - build one document of size <size> with <count> pages
    --sample-poster - build a sample of several different sizes posters
    --sample-multi - build a sample of us-letter size in several different page counts
    --show-sizes - show a list of all page sizes supported by Typst
```

### Build Using Makefile
In addition you will need *make*, and *fish*.

Build the complete suite include test suite and all distributions.
```
make all
```

Build test suite in *src* folder:
```
make tests
```

Build one test sample file in *src* folder:
```
make one
make a4
make booklet
make poster
```

Split test sample poster in *src* folder:
```
make split
```

Make standard distribution in *dist* folder:

```
make dist
```

Make sample auto-fit distribution in *dist-auto-fit* folder:

```
make dist-auto-fit
```

## Building the Booklet

Print the booklet on 8.5"x11" inch paper, duplexed (print on front and
back) on long edge, at 100% (don't scale to fit, it already includes adequate
margins).  If you don't have a duplex printer you will have to print odd
pages, put them back in printer (with proper orientation and inversion) and print even pages.  Cut in the exact middle
of the stack parallel to the short edge.  Place the bottom stack of cut
sheets on top of the top stack, fold, and staple.  I was unsuccessful
printing on Linux using Cups but got perfect results on Windows from the
PDF-XChange Viewer.  Cups buggered the margins and image scale.


## Contact
You can reach me via *Contact* at one of my other sites: [What!](https://what.wrwetzel.com) or through github.

# Release History
* 1.0.0, 20-May-2026 - Initial release.

