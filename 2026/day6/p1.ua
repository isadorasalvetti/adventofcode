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
  ?
)

GetCorners ← (
  ≡(/+)
  ⌕ 2
)

GetConnections ← (
  ?
  ◡▽
  /↥
  ↥
)

ParseAsGrid "input.txt"
⊸GetCorners
?
GetConnections
⊚
# ⍢(GetConnections|≠ 1⧻⊚=0)
# +1 ⊚ = 0
