ParseLine ← (
  °□
  ⊸≠@-
  ⊜□
  ⊃(⋕°□⊢)(□ ⊜⋕ ⊸≠@, °□ ⊣)
  ⊂
)

# MakeEmptySquare ← (⬚0 ˜↯ [](⊂⊸∘)) # Takes a scalar
MakePoint   ← (⊞⊂∩°□⊢⟜⊣)
AddReverses ← (⊂≡⇌ ⊸∘)
Trim ← (
  ⊸/+
  (>0)
  ⟜▽
  ≡▽¤
)

# Is slow
# /↥⊸♭ # Max point
# MakeEmptySquare
# ˜(∧(⊙◌ ⍜⊡ 1))
# ⊙◌ ⍜⊡ 0 [0 0]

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
  ?
)

GetCorners ← (
  ≡(/+)
  ⌕ 2
)

GetConnections ← (
  ◡▽
  /↥
  ↥
)

ParseAsGrid "Input.txt"
⊸GetCorners
# do GetConnections
# = 1⧻⊚=0

⍢(GetConnections|≠ 1⧻⊚=0)
+1 ⊚ = 0
