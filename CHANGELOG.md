# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.2.0] - work in progress

<details>
<summary>Migration guide from v0.1.X</summary>

The vertical position of a box no longer depends on its label.
Boxes, and thereby the surrounding layout, may shift slightly.
Remove any workarounds that gave all labels the same extent,
e.g. invisible struts (`hide`) or `vphantom`s inside of empty labels.

</details>

### Added

### Changed

### Deprecated

### Removed

### Fixed

- Fix demo in README: replace `color:` by `stroke:`
- Center boxes vertically on the math axis, regardless of their label.
  Labels share the baseline of the surrounding math or text.

### Security

## [0.1.0] - 2026-04-02

### Added

- Draw rectangular, triangular, and diagonal matrices
- Configurable `stroke` and `fill`

<!--
Below are the target URLs for each version
You can link version numbers (in level-2 headings)
to the corresponding tag on GitHub, or the diff
in comparison to the previous release
-->

[0.2.0]: https://github.com/jonas-schulze/drawmatrix-typst/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/jonas-schulze/drawmatrix-typst/releases/tag/v0.1.0
