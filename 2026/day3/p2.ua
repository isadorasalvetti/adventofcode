TREES ← (
  &fras
  ⊸≠ @\n
  ⊜∘
  = @#
  ⊚
)

RotateCC ← (⊂ ⊃(⊣|× ¯1 ⊢))
RotateCW ← (⊂ ⊃(× ¯1 ⊣|⊢))

MakeSquareEdge ← (
  ⊸(- ⊃(⊢|⊣)
    ⊃(RotateCW|RotateCC¯))
  ⊂¤
  -
)

IsSquare ← (
  ⊃(/+ ∊¤⊢|/+ ∊¤⊣)
  = 2 +
)

Forest ← TREES "input.txt"
⧅< 2 Forest
?
≡MakeSquareEdge
?
≡(˜IsSquare Forest)
÷2 /+

# MakeSquareEdge [[0 0] [0 1]]
# RotateCW [1 2] RotateCC [1 0]
