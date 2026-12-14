#import "/src/lib.typ": drawmatrix

#set page(width: auto, height: auto, margin: 5pt)

// Boxes are centred on the math axis regardless of their label:
$
  #drawmatrix(width: .6, height: .6)[$T_k$] =
  #drawmatrix(width: 1.3, height: .6)[$V_k^T$]
  #drawmatrix(width: 1.3, height: 1.3)[$A$]
  #drawmatrix(width: .6, height: 1.3)[$V_k$]
$
$
  #drawmatrix(width: 1.3, height: 1.3)[$Delta_(k+1)$] =
  #drawmatrix(width: 1.3, height: 1.3)[$Delta_k$] +
  #drawmatrix(width: .12, height: 1.3)[]
  #drawmatrix(width: 1.3, height: .12)[]
$

// Labels share the baseline of the surrounding math:
$
  x_k A
  #drawmatrix(upper: true)[$x_k$]
  #drawmatrix(lower: true)[$A$]
  #drawmatrix(diagonal: true)[$V_k^T$]
  #drawmatrix(upper: true, height: 1.5)[$R$]
  #drawmatrix(lower: true, width: 1.5)[$L$]
  #drawmatrix(width: 1.5)[$a / b_(c_d)$]
  a / b_(c_d)
$

// Inline, outside of math:
Text #drawmatrix[$A_k$] text #drawmatrix[Ag] text #drawmatrix[] text.

// Labels without a unique baseline are centred in their box,
// and the surrounding text size is respected:
$
  - #drawmatrix[a \ b] #drawmatrix[$ A $] -
  A_(- #drawmatrix(scale: .5)[1] #drawmatrix(scale: .5)[] -)
$
