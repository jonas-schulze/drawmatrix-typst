# AGENTS.md

`drawmatrix` is a [Typst](https://typst.app) package that draws matrices as labelled boxes inside of equations.
It is inspired by the LaTeX package of the same name and builds on [CeTZ](https://typst.app/universe/package/cetz).

## Layout

- `src/lib.typ`: the whole implementation and the package entrypoint
- `tests/<name>/`: visual regression tests, run by [Tytanic](https://github.com/typst-community/tytanic) (`tt`)
- `docs/thumbnail.typ`: source of `thumbnail-{light,dark}.svg`, which are shown in the README
- `docs/manual.typ`: source of the manual (still empty)
- `scripts/`: packaging helpers called by the `Justfile`

## Commands

- `just test`: run all tests; `just test <name>` runs a single one
- `just update <name>`: update the reference images of a test
- `just doc`: regenerate the manual and the thumbnails
- `just install`: install the package as `@local/drawmatrix:<version>`
- `just ci`: run the tests and build the docs

## Versioning

The project follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
Before 1.0, incompatible changes bump the minor version.
This includes changes that noticeably alter the output of existing documents, even if the API stays the same.

During development, use the version of the *next* release, not of the latest one.

- It tells developers whether the next release will be compatible.
- A `just install`ed development version can be used in parallel to the latest release, instead of overriding it.

The first change after a release must therefore bump the version.
If a later change turns a compatible release into an incompatible one, bump it again.
Keep these places in sync:

- `version` in `typst.toml`
- the import in `README.md`
- the topmost section of `CHANGELOG.md`, marked `work in progress` until its release,
  and its compare link at the bottom of the file

## Changelog

Add every user-facing change to the topmost section of `CHANGELOG.md`.
If it affects existing documents, describe what to do in the migration guide of that section.

## Tests

- Always generate new tests with `tt new <name>`; never create their files or directories manually.
  Then edit the generated `test.typ`, and import the package via `/src/lib.typ`.
- For a bug fix, check that the new test fails without the fix.
- Update references only for intended changes, and look at the images before and after.
- A test with a `ref.typ` (e.g. `scale`) is compared to the output of that file.
  Its `ref/` directory is generated and must not be committed.
- CI tests several Typst versions, see `.github/workflows/tests.yml`.
  Avoid features that are missing in the oldest one.

## Alignment

Preserve these properties when changing `drawmatrix`:

- Boxes are vertically centered on the math axis, regardless of their label.
- Single-line labels share the baseline of the surrounding math or text.
- Labels without a unique baseline (multiple lines, block-level) are centered in their box.

## Style

- In Markdown files, write one (partial) sentence per line.
- Files that should not be part of the published package must be listed
  in both `.typstignore` and `exclude` in `typst.toml`.

## Releases

Pushing a tag `v<version>` triggers `.github/workflows/release.yml`,
which creates a GitHub release and pushes the package to a fork of `typst/packages`.
The tag must match the version in `typst.toml`.
Replace `work in progress` in `CHANGELOG.md` by the release date first,
and let its compare link end in the new tag instead of `HEAD`.
Only tag or push when asked to by the maintainer.
