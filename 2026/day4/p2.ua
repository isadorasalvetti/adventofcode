Code ← (
  &fras "input.txt"
  ⊸≠@\n
  ▽
)

IsPeriodW ← (
  ⤚◡⊙⧻
  ⌈÷
  ⊂
  ⬚@?↯
  ⍉
  ⟜≡(⧻◴)
  ≡/↥∊@?
  -
  /↥
  ⨬(×0)× ⊸=1
)

Tries ← (⌊ ÷ 10 ⧻ Code)
ScanCode ← (
  ⊸Tries
  + 1 ⇡
  ⊙¤
  ≡IsPeriodW
  ⊸≠ 0
  ▽
  /↧
  ↥ 1
)

ScanCode Code
