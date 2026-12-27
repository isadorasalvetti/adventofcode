TREES ← (
  &fras
  ⊸≠ @\n
  ⊜∘
  = @#
)

RotateCC ← (⊂ ⊃(⊣|× ¯1 ⊢))
RotateCW ← (⊂ ⊃(× ¯1 ⊣|⊢))

MakeSquareEdge ← (
  ⊸(- ⊃(⊢|⊣)
    ⊃(RotateCW|RotateCC¯))
  ⊂¤
  -
)

ForestMap ← TREES "input.txt"
Forest    ← ⊚ForestMap

IsSquare ← (
  ⊃(⬚0˜⊡ForestMap ⊢|⬚0˜⊡ForestMap ⊣)
  = 2 +
)

⧅< 2 Forest
≡MakeSquareEdge
≡IsSquare
÷2 /+

# MakeSquareEdge [[0 0] [0 1]]
# RotateCW [1 2] RotateCC [1 0]
