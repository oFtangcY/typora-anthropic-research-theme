# Anthropic Research — a Typora theme

English | [中文](README.zh.md)

An unofficial Typora theme for long-form, text-first Markdown, designed after Anthropic's research articles such as [Working with AI](https://www.anthropic.com/research/working-with-ai). It pairs a warm paper surface and a measured serif column on screen with a US Letter print layout matched to a 29-page research-article reference: serif body text, restrained sans headings, full-bleed figures, code panels, endnotes, and a running footer. The Outline panel is set as the numbered, ruled contents list from those articles, with Typora's tab strip removed. Chinese is set alongside the Latin faces with Noto Serif SC / Noto Sans SC and, for emphasis, LXGW WenKai, with weights calibrated so both scripts sit at the same optical tone.

## Quickstart

1. **Get the files.** Clone this repository, or download a release ZIP.
2. **Add the Latin fonts.** Place the thirteen OTFs listed in [Latin fonts](#latin-fonts) into `anthropic-research-fonts/`, beside `cjk/`. They are not redistributed with the theme; without them Typora falls back to system serifs.
3. **Copy the theme into Typora.** Put `anthropic-research.css` and the whole `anthropic-research-fonts/` folder into Typora's theme directory:

    - macOS: `~/Library/Application Support/abnerworks.Typora/themes`
    - Windows: `%APPDATA%\Typora\themes`
    - Linux: `~/.config/Typora/themes`

    ```bash
    # macOS, from the repository root
    THEMES="$HOME/Library/Application Support/abnerworks.Typora/themes"
    cp anthropic-research.css "$THEMES/"
    cp -R anthropic-research-fonts "$THEMES/"
    ```

4. **Switch and check.** Restart Typora, choose the theme under **Preferences → Appearance**, and open `demo.md` to check the screen and print views. PDF export settings are [here](#pdf-export).

Bug reports and compatibility notes are welcome from anyone — [open an issue](../../issues/new) with your Typora version, your OS, whether the problem appears on screen or in print, and a small Markdown sample if you can. Reports are what get bugs fixed.

![Screen preview of the theme](preview/demo-top.png)

![Print preview: five US Letter pages](preview/demo-print-pages.png)

## What is included

- **Screen design** — 646px reading measure, 17.5px/1.74 Anthropic Serif Text (Noto Serif SC Text 450 for Chinese), 42px display title with a 53% hairline, sans section headings, blue links, warm paper `#FAF9F5`.
- **Numbered outline** — a 13/20 sans and Anthropic Mono contents list in the sidebar: hairline rows, zero-padded section numbers, display-serif document title, and a quiet active state. The Files / Outline / Search tab strip is hidden, so the panel opens straight onto the list.
- **Print design** — 612 × 792pt pages, 406pt body measure, 11/18pt serif, 15/19.5pt H2, 11/18pt H3, 438.16pt code panels, full-bleed figures and tables, 8/11pt captions and endnotes.
- **Bundled Chinese fonts** — seven WOFF2 subsets (Noto Serif SC at 450/550 and display 500, Noto Sans SC at 400/600, Noto Sans Mono CJK SC, LXGW WenKai), all under the SIL Open Font License, so Chinese renders offline with no network request.
- **Latin fonts not included** — the theme expects thirteen static instances of Anthropic Serif Text, Sans Text, Mono, and Serif Display in `anthropic-research-fonts/`, but they are Anthropic's proprietary faces and are not redistributed here; see [Latin fonts](#latin-fonts). Without them the Latin text falls back to Iowan Old Style / Georgia and measurements shift slightly.
- **One ornament** — the hairline under the title. Everything else is spacing, type, and rules.
- **No cover** — the reference's sage cover is intentionally omitted; page 1 is a typographic title page instead.
- **No dark mode** — this is a single light theme; a dark companion is not included.

## Repository layout

```text
anthropic-research.css        The theme
anthropic-research-fonts/     Latin faces (13 OTFs) — not in this repo, see Latin fonts
  cjk/                        Chinese subsets (7 WOFF2 + OFL licences)
demo.md                       Demonstration article
assets/
  figure-adoption.png         Illustrative chart used by the demo
preview/
  demo-top.png                Screen, top of page (1440 × 1000)
  demo-full.png               Screen, whole article (1440 × 5157)
  demo-overview.png           Screen, reduced overview (720 × 2578)
  demo-print-p1.png           Print, page 1 at 1.5×
  demo-print-pages.png        Print, all five pages
  sidebar-outline.html        Typora-DOM mock used for the outline preview
  sidebar-outline.png         Screen: outline beside the article
  sidebar-outline-detail.png  Screen: the outline panel alone
```

## Install

Copy the stylesheet and its font folder into Typora's theme directory.

```bash
# macOS
THEMES="$HOME/Library/Application Support/abnerworks.Typora/themes"
cp anthropic-research.css "$THEMES/"
cp -R anthropic-research-fonts "$THEMES/"
```

On Windows the folder is `%APPDATA%\Typora\themes`; on Linux it is `~/.config/Typora/themes`. Restart Typora or reopen **Preferences → Appearance** and choose **Anthropic Research**.

The font folder is namespaced (`anthropic-research-fonts/`) so it will not collide with the fonts of another theme. Keep its `cjk/` subfolder in place: the stylesheet references it for Chinese, and without it Chinese falls back to system fonts. The Latin faces are not in this repository: place the thirteen OTFs listed under [Latin fonts](#latin-fonts) directly in `anthropic-research-fonts/`, beside `cjk/`, before restarting Typora.

## Latin fonts

The design is set in Anthropic's proprietary faces, which this repository does not distribute. The stylesheet maps thirteen files by name; the fonts' internal name tables do not matter, only the filenames and the outlines:

| File in `anthropic-research-fonts/` | Family | Weight / style |
|---|---|---|
| `AnthropicSerif-Text-Regular.otf` | Anthropic Serif Text | 400 |
| `AnthropicSerif-Text-Italic.otf` | Anthropic Serif Text | 400 italic |
| `AnthropicSerif-Text-Semibold.otf` | Anthropic Serif Text | 600 |
| `AnthropicSerif-Text-SemiboldItalic.otf` | Anthropic Serif Text | 600 italic |
| `AnthropicSans-Text-Regular.otf` | Anthropic Sans Text | 400 |
| `AnthropicSans-Text-Italic.otf` | Anthropic Sans Text | 400 italic |
| `AnthropicSans-Text-Semibold.otf` | Anthropic Sans Text | 600 |
| `AnthropicSans-Text-SemiboldItalic.otf` | Anthropic Sans Text | 600 italic |
| `AnthropicMono-Regular.otf` | Anthropic Mono | 400 |
| `AnthropicMono-Italic.otf` | Anthropic Mono | 400 italic |
| `AnthropicSerif-Display-Regular.otf` | Anthropic Serif Display | 400 |
| `AnthropicSerif-Display-Medium.otf` | Anthropic Serif Display | 500 |
| `AnthropicSerif-Display-Italic.otf` | Anthropic Serif Display | 400 italic |

**Where to get them.** If you already have these faces from an authorized source, rename them to the filenames above. Otherwise, the maintainer's copies are static instances generated with fontTools from Anthropic's variable web fonts — weights 400 and 600, optical size 16 for the text faces — and the variable fonts served by anthropic.com can be instanced locally for personal use the same way:

```bash
# one static instance per row of the table above, e.g.
fonttools varLib.instancer <variable-font> opsz=16 wght=400 \
  -o AnthropicSerif-Text-Regular.otf
```

Axis names and the source files depend on what your copy of the variable fonts ships; check its `fvar` table first. Use static instances rather than one variable file under thirteen names: the stylesheet sets `font-synthesis: none`, so bold and italic come only from real cuts.

These files are kept out of the repository deliberately, and they should stay out of forks too — they are Anthropic's property, and what is licensed here covers only the OFL Chinese subsets.

**Without them**, Latin text falls back to Iowan Old Style, Georgia, or the system serif (see the stacks at the top of the stylesheet) and the page sets with different measurements. Chinese is unaffected, since the CJK subsets are bundled. All preview images and the demo were rendered with the full set in place.

## Sidebar outline

![Typora Outline panel with numbered sections](preview/sidebar-outline-detail.png)

The Outline panel is a transcription of the contents list at the top of an Anthropic research article: a numbered, ruled column rather than a stack of pills. The document H1 sits above the list in Anthropic Serif Display; H2 sections are numbered 01, 02, … in Anthropic Mono; H3 aligns with the section labels, and each deeper level steps in another 32px. Labels are 13px/20px Anthropic Sans Text with 0.01em tracking. Every row has 12px of air above and below and a 1px `#DCD7CB` rule on top; numbered rows use a 16px mono column with 16px between number and label.

The current heading is marked only by darkening its number and label to `#231F20` — no fill, pill, or weight change, matching the understated active state on the website. Hovering darkens the label without adding a background; the collapse chevron appears only on hover or on an open section. Section numbers are CSS counters generated from heading order and restart at each H1, so the Markdown stays plain and body headings are never renumbered.

The preview above is a browser mock of Typora's outline markup at a 300px panel width; [see it beside the article](preview/sidebar-outline.png). The panel is screen chrome only: it is hidden in print and has no effect on the PDF.

Typora's tab strip is removed rather than restyled. Both tab-bar variants, the outline title and divider, and the duplicate Files tab shown in search mode are hidden; the panel content starts directly below a paper-colored title strip, with no black band or second row above the list. Switch panels from Typora's **View** menu or its sidebar shortcuts.

## Writing for the theme

### Title and standfirst

Start with one `#` heading. The paragraph immediately after it is set as a standfirst: slightly larger, softer, and limited to 56 characters per line. The hairline under the title is generated by CSS, not by a horizontal rule.

```markdown
# The Unit of Adoption

AI arrives as a tool, but it changes the shape of a workflow.
```

### Figures and captions

Put the image in its own paragraph, then put the caption in the next paragraph beginning with a bold figure label. In print, the image and caption break out to the full 504pt measure; on screen the caption is 13px sans.

```markdown
![A horizontal bar chart of adoption bottlenecks](assets/figure-adoption.png)

**Figure 1:** Where adoption stalls. The values are illustrative.
```

The full-bleed print treatment uses `p:has(> img:only-child)`, supported by current WebKit, Chromium, and WeasyPrint. If an older engine ignores it, the figure remains inside the text measure but stays legible.

### Tables, lists, quotes, and code

Standard GFM works. Tables get a full-bleed print treatment with 0.75pt rules and 8pt uppercase heads. Bullet and ordered lists use custom markers so the print geometry matches the reference (text at 126pt, markers at 108pt). Blockquotes are indented to 144pt in print, without a rule or fill. Fenced code becomes a 438.16pt panel with a `#E6E7E8` ground; long lines wrap rather than overflow.

### Footnotes

Use ordinary Markdown footnotes:

```markdown
A tool becomes useful inside a repeatable unit of work.[^1]

[^1]: A repeatable unit of work has an owner, inputs, and a finish line.
```

Both Typora's `.footnotes` and Python-Markdown's `.footnote` containers are styled. In print the footnote block gets a 207pt hairline and 8/11pt text, with a 6.5pt marker.

### YAML front matter

A YAML block at the top of the file is set as a quiet metadata block rather than a code panel. On engines that support CSS named strings, the running footer takes its left-hand text from the first H1; keep the document title in an H1 even when the YAML block carries other metadata.

## Chinese typography

Chinese is treated as a first-class script, not a fallback. Every stack lists the Anthropic face first and a Chinese companion second, so Latin words, digits, and punctuation keep the original face while Han characters take the Chinese one; `unicode-range` confines the Chinese faces to Han and CJK punctuation, so they are never downloaded for a purely English document.

Weights are calibrated per script, because Noto's nominal 400 reads heavier than Anthropic Serif Text at the same size. The Chinese body face is instanced at 450 and strong at 550, which keeps the Latin contrast without letting Chinese bold shout; the display title uses a 500 cut of Noto Serif SC, and sans headings and table heads use Noto Sans SC 600.

| Context | Latin | Chinese |
|---|---|---|
| Body | Anthropic Serif Text 400 | Noto Serif SC Text 450 |
| Strong | Anthropic Serif Text 600 | Noto Serif SC Text 550 |
| H1 | Anthropic Serif Display 400 | Noto Serif SC Display 500 |
| H2–H5, table heads | Anthropic Sans Text 600 | Noto Sans SC Text 600 |
| Captions, labels, sidebar | Anthropic Sans Text 400 | Noto Sans SC Text 400 |
| Code | Anthropic Mono 400 | Noto Sans Mono CJK SC 400 |
| Emphasis, H6 | Anthropic Serif Text Italic | LXGW WenKai |

Emphasis in Chinese is a change of face rather than a slant. LXGW WenKai is declared `font-style: italic` even though the file is upright, so `*emphasis*` over Chinese renders as Kai, while Latin emphasis still finds the real Anthropic italic ahead of it in the stack. `font-synthesis: none` prevents the browser from faking bold or oblique faces anywhere in the article.

Running text is 17.5px/1.74 with `line-break: strict` to keep Chinese punctuation inside the measure; the 640px breakpoint becomes 16.5px/1.7. The subsets carry GB2312 (6,889 characters) plus CJK punctuation; rarer characters fall through to Songti SC, PingFang SC, or the reader's system Chinese font. Print uses the same companions, and Chromium's print-to-PDF embeds the Chinese faces along with the Latin ones.

Because Latin faces come first in each stack, shared punctuation such as curly quotes and ellipses is drawn by the Anthropic face; Han characters and full-width forms come from the Chinese subset. This is a CSS stack-order consequence, and it reads naturally in mixed text.

## PDF export

To reproduce the reference geometry, use these settings:

| Setting | Value |
|---|---|
| Paper size | US Letter |
| Top margin | 18.15 mm |
| Bottom margin | 18 mm |
| Left and right margins | 19.05 mm |
| Header / footer | Off — the theme draws its own footer |
| Background graphics | On |

The same values are declared in the stylesheet's `@page` rule, so WeasyPrint and Chromium use them even when the export dialog does not expose margin controls. If your Typora build applies both dialog margins and `@page` margins, set the dialog margins to none and let the stylesheet own the page geometry.

The footer is drawn with CSS page-margin boxes. WeasyPrint 70 renders both the left-hand title and the right-hand page number; Chromium renders the page number but does not implement the `string(doctitle)` title; Typora's macOS export may ignore the boxes entirely. If the footer is missing from your PDF, enable Typora's built-in footer for page numbers, or export the document as HTML and print it from Chrome. The body layout, figures, captions, and footnotes do not depend on the margin boxes.

## Fidelity

The print design was verified by re-setting page 2 of a supplied 29-page US Letter reference with the theme. The specimen matched the reference's trim size, 406pt body measure, 11/18pt serif body and the geometry below; the measured deltas were extracted with PyMuPDF from the two PDFs, not estimated visually. The verification pass predates the Chinese pass's small H1/H2 leading and tracking adjustments (print H1 1.1 → 1.16 leading, print H2 18.75 → 19.5pt, plus reduced negative tracking); body leading, measures, margins, code, figures, tables, footnotes, and the footer are unchanged.

| Property | Reference | Theme |
|---|---|---|
| Trim size | 612 × 792pt | 612 × 792pt |
| Body measure | 406pt (x 108–514) | 406pt (x 108–514) |
| Body type | Serif 11/18pt, `#231F20` | Anthropic Serif Text 11/18pt, `#231F20` |
| H2 | Sans 600, 15/18.75pt, top 51.5pt | Sans 600, 15/19.5pt (extra leading for Chinese), top 51.46pt |
| Code panel | 438.16pt wide, 150pt for the 9-line proof, `#E6E7E8` | Same |
| Figure / caption | 504pt wide at x 54; 8/11pt sans | Same; caption 14.9pt below image |
| Footer | 8pt sans 600 `#939598`, top 758pt | Same |
| Footnote | Rule 99–306pt, 8/11pt, marker 6.5pt | Same |

One line of the opening Summary paragraph breaks differently: the reference ends line 4 at “enterprise” and carries “customers. We found:” to line 5; the theme fits “customers.” on line 4 and carries only “We found:” to line 5. It is a sub-point font-metric difference, not a spacing difference; the paragraph keeps the same number of lines and the same first-line position. The demo renders as 5 pages; the reference is 29 pages because its article is longer, not because its type is denser.

## Design notes and limitations

- **WebKit page margin boxes.** WeasyPrint 70 produced both the reference and the verification PDFs, and it honors `@bottom-left` / `@bottom-right`. Typora's macOS print engine may not; see the footer note above.
- **Fonts are static instances.** The Latin OTFs (not bundled; see [Latin fonts](#latin-fonts)) were generated from Anthropic's variable web fonts at weights 400 and 600, optical size 16 for text. Advance widths and shapes match the source, but a fraction of a point can differ from a different rasterization or line breaker, which is the source of the one line-break delta above. The Chinese faces are static instances of the Noto CJK variable fonts (Noto Serif SC at 450/550/500, Noto Sans SC at 400/600), subsetted to GB2312 plus CJK punctuation with `pyftsubset` and stored as WOFF2.
- **No numbered headings in the body.** The sidebar outline numbers H2 sections automatically, but the article keeps plain headings; there is no in-document table of contents or body numbering. Add those in Markdown if a piece needs them.
- **The demo chart is illustrative.** It exists to show figure, caption, and full-measure layout; its values are not data.

## Attribution

This is a fan-made theme and is not affiliated with or endorsed by Anthropic. Claude, Anthropic, Anthropic Serif, Anthropic Sans, Anthropic Mono, and the research-article design are the property of Anthropic. The Latin font files are not part of this repository: obtain them locally for personal use, and do not redistribute them.

The Chinese companions are Noto Serif SC, Noto Sans SC, and Noto Sans Mono CJK SC (SIL Open Font License, from the Noto project), plus LXGW WenKai by LXGW (SIL OFL 1.1). LXGW WenKai's reserved names carry an additional permission for subsets converted to WOFF/WOFF2 solely for web-font delivery, which is how the theme ships it. The three licence files are kept beside the subsets in `anthropic-research-fonts/cjk/`.

The demonstration essay and the chart are original and are included only to exercise the theme's typography, figure, code, table, and footnote treatments.

## License

The theme's own files — CSS, demo article, preview images, and documentation — are released under the [MIT License](LICENSE). The bundled Chinese WOFF2 subsets remain under the SIL Open Font License described above; Anthropic's Latin fonts are not covered by this license and are not distributed in this repository.