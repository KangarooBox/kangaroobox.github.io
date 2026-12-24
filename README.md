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
