#import "/src/lib.typ": drawmatrix

#set page(width: auto, height: auto, margin: 5pt)

#let dm = drawmatrix.with(stroke: gray)
#let triu = dm.with(upper: true)
#let tril = dm.with(lower: true)
#let diag = dm.with(diagonal: true)

// One page per shape:
$ #triu[1] #triu(width: 2)[2] $
#pagebreak()
$ #tril[1] #tril(height: 2)[2] $
#pagebreak()
$ #diag[1] $
