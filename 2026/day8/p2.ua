Parse ← (
  &fras
  °$"Seed: _\nPassword start: _\nPassword length: _"
  ⊃(⊙⋅◌|⋕⋅⋅∘|-1 ⋕⋅⊙◌)
)

TakeOffset ← |2 (
  -1
  ⟜↘
  +1
  ↙
)

Reading         ← "input.txt"
Offset          ← 100000000000000
Parsed          ← Parse Reading
PasswordIndices ← (+ Offset + ⋅⇡ Parsed)
Seed            ← (⊙⋅◌ Parsed)

Tn ← (÷ 2 (× ⊸(+ 1)))
GetSteps ← (
  # returns number of steps + offset
  ⊸°Tn
  ⟜Tn⌊
  ⊙-
)

GetSourceIndex ← (
  - ⧻ Seed
  GetSteps
  × 2 # block starting index
  ˜-  # my index
)

LoopSourceIndex ← (
  ⍢(GetSourceIndex|> (- 1 ⧻ Seed))
)

PasswordIndices
≡LoopSourceIndex
≡(˜⊡ Seed)
