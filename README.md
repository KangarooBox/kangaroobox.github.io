# KangarooBox.com

Source for the [kangaroobox.com](https://kangaroobox.com) website, built with [Jekyll](https://jekyllrb.com/) 4.

## Local development

Requires Ruby 3.4 (see `.ruby-version` / `.tool-versions`).

```sh
bundle install
bundle exec jekyll serve --livereload
```

Then open http://localhost:4000.

## Deployment

Pushing to `master` runs `.github/workflows/pages.yml`, which builds the site and deploys it to GitHub Pages.
(In repo Settings → Pages, Source must be set to **GitHub Actions**.)

## One-pagers

The printable PDFs in `assets/` are generated from HTML sources in `_one-pagers/`
(Jekyll ignores that folder, so the sources aren't published):

| Source | Output |
| --- | --- |
| `_one-pagers/general.html` | `assets/kangaroobox-one-pager.pdf` (linked from the site) |
| `_one-pagers/schools.html` | `assets/kangaroobox-schools-one-pager.pdf` (unlinked) |

Edit the HTML, then rebuild with Chromium or Chrome installed:

```sh
_one-pagers/build.sh            # all
_one-pagers/build.sh schools    # just one
```
