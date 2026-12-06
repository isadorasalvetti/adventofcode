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
Oct    ← (⌝⊥ 10 ⊥ 8 ◌)
Bksp   ← (⌝⊥ 10 ↘ 1 ⊥ 10 ◌)
DoNoth ← (◌)

Operator ← (
  ˜(⊙∘)
  (⊣⊢⟜⊣)
  ⨬(Appen|Multi|Div|Replace|Oct|Bksp|DoNoth)
)

Run ← |2 (
  ⊙°⊂
  Operator
  ⍣Run∘
)

# Operator
Appen [0 9] 0    # 0
Multi [0 9] 0    # 1
Div [0 10] 0     # 2
Replace [4 0] 10 # 3
Oct [0 0] 0      # 4
Bksp [0 0] 2     # 5
DoNoth [0 0] 0   # 6

Replace [4 0] 0 # 3

Solve ← (
  ⊸∘⊸∘ ? Operations
  ⊂ ⊂
  ⧅≠ 3
  ≡(Run 0)
  ⍆◴
  /+
)

# Test ← "[9] [9] [9]"
# Run 0 Operations Test
Solve Input
