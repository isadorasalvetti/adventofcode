Input  ← "[1->9] [7] [9] [*5] [bksp] [*9] [oct] [/3] [0->4]"
Sample ← "[9] [*9] [/2] [1->9] [oct] [bksp]"

PAppen ← (
  °□
  ˙⍤ = 3 ⊸⧻
  ⇌⬚0↯ 2⋕ ▽ [0 1 0]
  □ ⬚0 ⊂ [[0 0]]
)

PMulti ← (
  °□
  ˙⍤ ⊸˜∊ @*
  ⇌⬚0↯ 2⋕ ▽ [0 0 1 0]
  □ ⬚0 ⊂ [[0 1]]
)

PDiv ← (
  °□
  ˙⍤ ⊸˜∊ @/
  ⇌⬚0↯ 2⋕ ▽ [0 0 1 0]
  □ ⬚0 ⊂ [[0 2]]
)

PRep ← (
  °□
  ˙⍤ = 6 ⊸⧻
  ⇌≡⋕ ▽ [0 1 0 0 1 0]
  □ ⬚0 ⊂ [[0 3]]
)

POct ← (□[[0 4][0 0]] ˙⍤ = □"[oct]")
PBk  ← (□[[0 5][0 0]] ˙⍤ = □"[bksp]")

Operations ← (
  ⊸≠@ 
  ⊜□
  ≡⍣PAppen∘
  ≡⍣PMulti∘
  ≡⍣PDiv∘
  ≡⍣PRep∘
  ≡⍣POct∘
  ≡⍣PBk∘
  ≡°□
)

Appen ← (+ ⊙(× 10) ⊣)
Multi ← (× ⊣)
Div   ← (⌊ ÷ ⊣)
Replace ← (
  ⊙(⊥ 10)
  ⊙(⨬(⊂0)∘ ⊸(> 0 ⧻))
  ⊙⊢⊸⊣
  ⊃(♭=⊙◌|♭⋅⋅∘|⋅∘)
  ⍜▽◌
  ⌝⊥ 10
)
Oct  ← (⌝⊥ 10 ⊥ 8 ◌)
Bksp ← (⌝⊥ 10 ↘ 1 ⊥ 10 ◌)

Operator ← (
  ⊢⟜⊣(⊢⟜⊣)
  ⊃(⋅∘|⋅⋅∘|∘)
  ⨬(Appen|Multi|Div|Replace|Oct|Bksp)
)

# candidates [[func2 1] [func2 2]] # presses to do
# seen [[func1 1] [func1 2]] # wont do again
# results [0]
# acc [0 1 2 3 4 5] # results

# for every func & result
# make [[func 1][func 2]]...
# remove if in seen
# add to seen
# apply -> new results
# prune > 999
# add to acc

MakeCandidatesList ← (⊞(⍜⊡◌ [0 0]) Operations Input)
FilterCandidates ← (
  ∩≡□
  ⟜˜∊
  ⊙(=0)
  ˜▽
  ≡°□
)
FilterMaxDigits ← (▽ ⊸≤ 9999)

Solve ← |3 (
  ⊸(˙⍤ > 0 ⧻)
  ⟜⊂
  ♭₃MakeCandidatesList
  ⊃(FilterCandidates ⊙◌∘|⍆◴⋅∘|◴⊂ ⊙◌∘)
  ≡Operator
  ◴FilterMaxDigits
  ⍣Solve (∘◌)
)

Solve [0] [] [] # To execute, acc, seen
/+
