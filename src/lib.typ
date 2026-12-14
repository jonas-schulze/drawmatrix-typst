#import "@preview/cetz:0.4.2"

// Height of the math axis above the baseline, at the current text size.
//
// Typst does not expose this font constant, so measure it:
// a delimiter-free `vec` is centred on the axis,
// i.e. it extends `2 * axis` further above the baseline than below it.
// The struts isolate these extents by dominating the opposite direction.
// Only differences are used, since Typst trims the height of inline equations.
// Must be called within `context`.
#let math-axis() = {
  let strut(height, ..args) = box(width: 0pt, height: height, ..args)
  let total(body) = measure(math.equation(body)).height
  let probe = math.vec(delim: none, strut(4em))
  let below = total(probe + strut(10em))
  let above = total(probe + strut(10em, baseline: 100%))
  // Equations may have a different text size than their surroundings,
  // e.g. if placed in a subscript, or due to a show rule.
  let em = (total(strut(20em)) - total(strut(10em))) / 10
  if em == 0pt { 0pt } else { (above - below) / 2 / em * 1em.to-absolute() }
}

// Distance from the top of a label, as laid out by CeTZ, to its baseline.
// Returns `none` if there is no unique baseline,
// i.e. if the label is empty, has multiple lines, or is block-level.
// Must be called within `context`.
#let label-ascent(body) = {
  // Same edges as used by `cetz.draw.content`:
  let total(body) = measure(text(top-edge: "cap-height", bottom-edge: "baseline", body)).height
  let height = total(body)
  let strut = box.with(width: 0pt, height: height)
  // A strut standing on the baseline of the first line hides everything above,
  // and one hanging from the baseline of the last line hides everything below.
  let first = 2 * height - total(strut() + body)
  let last = total(body + strut(baseline: 100%)) - height
  if first > 0pt and calc.abs(first - last) < 0.001pt { first }
}

#let drawmatrix(
  scale: 1,
  width: 1,
  height: 1,
  stroke: black,
  fill: none,
  upper: false,
  lower: false,
  diagonal: false,
  x,
) = {
  if int(upper) + int(lower) + int(diagonal) > 1 {
    panic("At most one of upper/lower/diagonal can be enabled.")
  }
  // Dimensions:
  let total-width = scale * width
  let total-height = scale * height
  let min-dim = calc.min(total-height, total-width)
  // Coordinates:
  let north-west = (0, 0)
  let south-west = (0, -total-height)
  let diag-end = (min-dim, -(min-dim))
  let south-east = if upper and total-height > total-width {
    (total-width, -(min-dim))
  } else if lower and total-height < total-width {
    diag-end
  } else {
    (total-width, -total-height)
  }
  let north-east = (total-width, 0)
  context {
    let label = [#x]
    let axis = math-axis()
    let ascent = label-ascent(label)
    cetz.canvas(
      // Centre the shape on the math axis of the surrounding line.
      // CeTZ resolves this coordinate with the y-axis pointing down.
      baseline: (rel: (0, axis), to: "matrix.center"),
      {
        import cetz.draw: content, rect, line
        // Bounding box:
        rect(
          stroke: none,
          fill: none,
          north-west, south-east,
          name: "matrix",
        )
        // Shape:
        let points = if upper {
          (north-west, diag-end, south-east, north-east)
        } else if lower {
          (north-west, south-west, south-east, diag-end)
        } else if diagonal {
          (north-west, diag-end)
        } else {
          (north-west, south-west, south-east, north-east)
        }
        line(
          stroke: stroke,
          fill: fill,
          close: true,
          ..points,
        )
        // User-supplied text:
        if ascent == none {
          content("matrix.center", label)
        } else {
          // Align the label's baseline with the surrounding line.
          content((rel: (0, ascent - axis), to: "matrix.center"), anchor: "north", label)
        }
      },
    )
  }
}
