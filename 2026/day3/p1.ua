TREES ← (
  &fras
  ⊸≠ @\n
  ⊜∘
  = @#
  ⊚
)

# SQUARES square-size top-left-corner
SQUARES ← (
  ⤙+ 1 [0 0]
  ⤙+ [0 1]
  ⤙+ [1 0]
  ∩⊟
  ⊂
  ↘ 1
  ×
  ⊙¤
  ≡+
)

Forest      ← TREES "input.txt"
LenForest   ← ⊢ ⍆ ⊣ Forest
SquareSizes ← + 1 ⇡ LenForest

GETSQUARES ← (
  ⊸˜≡= Forest ¤
  ≡/+
  = 1
  ˜▽ Forest
  ⟜˜≡-
  ⊙≡/+
  ˜⊕□
  ⊸≡(⧻°□)
  =2
  ▽
  ≡°□
  ≡/⊂
  ≡(▽ [0 1 1 0])
  ≡∊ ¤ Forest
  /+
)

# /+ ≡GETSQUARES Forest -- Faster but too small on input (?)

≡˜≡˜SQUARES SquareSizes¤ Forest
♭₃
≡≡(∊ Forest)
≡/+
=3
/+
