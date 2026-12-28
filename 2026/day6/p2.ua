ParseLine ← (
  °□
  ⊸≠@-
  ⊜□
  ⊃(⋕°□⊢)(□ ⊜⋕ ⊸≠@, °□ ⊣)
  ⊂
)

MakePoint   ← (⊞⊂∩°□⊢⟜⊣)
AddReverses ← (⊂≡⇌ ⊸∘)
Trim ← (
  ⊸/+
  (>0)
  ⟜▽
  ≡▽¤
)

ParseAsGrid ← (
  &fras
  ⊸≠@\n
  ⊜□
  ≡ParseLine
  ↘1⍆◴♭₂ ⬚0≡MakePoint
  (- 1 AddReverses)
  ⊸⧻
  ˜↯ 1
  ⬚0˜⌝⊡
  Trim
)

GetCorners ← (
  ≡(/+)
  ⌕ 2
)

GetConnections ← (
  ◡▽
  /↥
  ↥
  ⊙◌
)

Grid         ← ParseAsGrid "input.txt"
CornerCoords ← [[40 0][0 0][40 40][0 40]] # input
# CornerCoords ← [[0 0][2 2][2 0][0 2]] # sample
MidPoint ← 20   # 1                      
Target   ← 1680 # 6                      

GridSize ← ⧻ Grid

GetPoints ← (
  ⟜(÷ 2 /+ ⊢)
  ?
  ≡˜÷
  ¤CornerCoords
  ≡×
  ≡/+
  - MidPoint
)

Rot ← (
  ⊃(+ MidPoint ¯(+ ¯MidPoint ⊣)|+ MidPoint (+ ¯MidPoint ⊢))
  ⊂
)

Mirror ← ⊂⊃((+ (× 2 MidPoint) ¯⊢)|(+ (× 2 MidPoint) ¯⊣))

⊚GetCorners Grid
≡(⬚0↯ [GridSize] ⇌⬚0˜↯ 1 +1)

# ˜GetConnections Grid ⊢

# [391 702 862 1300] Corners
# [1171 243] D1 Corners

⟜≡(⊡ 1 △path(¤˜GetConnections Grid) (⊡ 2))
⟜≡(⊡ 1 △path(¤˜GetConnections Grid) (⊡ 1))
⟜≡(⊡ 1 △path(¤˜GetConnections Grid) (⊡ 0))
≡(⊡ 1 △path(¤˜GetConnections Grid) (⊡ Target))

⊂₄ ¤
-1
GetPoints
≡(× [1 ¯ 1])
?
≡(+ [20 66])

# Sample Transformation
# ≡Rot
# ≡(+ [10 20])

# flip x y
# rotate space
# offset
