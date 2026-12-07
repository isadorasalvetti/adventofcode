Code ← (
  &fras "sample.txt"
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

Tries ← (⌊ ÷ 1 ⧻ Code)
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
