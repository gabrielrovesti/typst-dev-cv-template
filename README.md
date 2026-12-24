# Typst CV Template for Developers

A clean, one-page CV that is easy to scan and easy to edit. You write the content in one file; the layout takes care of itself.

<img src="preview.png" alt="Example CV made with this template: contacts, skills and certifications in a tinted sidebar; experience on a timeline, projects and education in the main column." width="600">

- **Always one page.** Text size and spacing adjust to what you write. If it cannot fit, you are told which column is too long and by how much.
- **Content and design are separate.** Edit `content.typ` and never touch spacing.
- **One or more languages.** Translations sit side by side, so they do not drift apart.
- **Nothing extra to install.** No packages, no fonts, no icon sets: only Typst.
- **Accessible PDF.** Tagged, with a sensible reading order, and checked against PDF/UA-1.

## Quick start

**1. Install [Typst](https://github.com/typst/typst#installation)** (0.14 or newer)

| System | Command |
| :--- | :--- |
| Windows | `winget install Typst.Typst` |
| macOS | `brew install typst` |

On Linux, use your package manager or the link above. Open a new terminal afterwards.

**2. Get the template**

```bash
git clone https://github.com/gabrielrovesti/typst-dev-cv-template.git
cd typst-dev-cv-template
```

**3. Start from the example.** `content.typ` holds my own CV, so replace it with the fictional starter:

```bash
cp starter.typ content.typ
```

**4. Edit `content.typ` with a live preview.** The PDF is rebuilt every time you save:

```bash
typst watch main_en.typ cv.pdf --open
```

On Windows, Adobe Reader locks open PDFs. Use a browser as the viewer instead.

You can also use [typst.app](https://typst.app/): upload the `.typ` files and open `main_en.typ`.

## Files

| File | What it is |
| :--- | :--- |
| `content.typ` | **What the CV says.** Usually the only file you edit |
| `starter.typ` | A fictional CV to copy over `content.typ` |
| `template.typ` | How the CV looks |
| `main_en.typ`, `main_it.typ` | The files you compile, one per language |
| `build.cmd` | Windows: double-click to rebuild both PDFs. Set the output names at the top |

## Editing

A job looks like this:

```typst
(
  title: "Backend Engineer",
  org: "Company, City",
  from: "03/2024",        // no `to:` means it prints "Present"
  bullets: (
    [Cut API latency from *800 to 120 ms*],
    [Moved six services to *Kubernetes*],
  ),
),
```

| I want to | Do this |
| :--- | :--- |
| Hide something but keep it | Add `hide: true` to the item |
| Reorder jobs, projects or skills | Move the block |
| Reorder or remove sections | Edit `main` and `sidebar` at the end of `content.typ` |
| Show a section as cards, two per row | Add `style: "cards"` to it; items need `title`, `tech`, `text` |
| Show a section as short labelled lines | Add `style: "rows"` to it; items need `label`, `text` |
| Translate a text | Write `(en: [Hello], it: [Ciao])` instead of `[Hello]` |
| Add a language | Copy `main_en.typ`, change `lang`, and add the word for "Present" in `template.typ` |

A list with a single item needs a trailing comma: `([Only bullet],)`.

### Sidebar items

| Fields | Result |
| :--- | :--- |
| `icon`, `text`, `url` | Contact line. Icons: `place`, `phone`, `mail`, `web`, `github`, `linkedin` |
| `label`, `tags` | Group of skill tags |
| `title`, `note` | Bold line with a note below |
| `left`, `right` | Two aligned columns |

## Changing the look

Colours, font, margins, column width, text size and spacing are all in the `theme` block at the top of `template.typ`.

## Credits and license

Inspired by [AltaCV](https://github.com/liantze/AltaCV), [neat-cv](https://github.com/dialvarezs/neat-cv) and [Jake's Resume](https://github.com/jakegut/resume). Icons by [Feather](https://feathericons.com) (MIT).

Released under the [MIT license](LICENSE).
