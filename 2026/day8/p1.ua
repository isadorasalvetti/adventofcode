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

Reading      ← "Sample.txt"
Parsed       ← Parse Reading
TargetLength ← (⋅+ Parsed)
Seed         ← "0123456" # (⊙⋅◌ Parsed)

AddLength ← |2 (
  ?
  ◡˜TakeOffset
  ⇌
  ⊃(˜⊂⊙⊙◌|+1⋅⋅∘)
  ⊸⧻
  >TargetLength
  ⨬(AddLength|⊙◌)
)

AddLength Seed 1

◌Parsed
⊙↘
↙
