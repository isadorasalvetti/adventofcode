ParseFromX ← (
  # "B is +17,-161 from A"
  °$"_ is _,_ from _"
  ⊙∩⋕
  ⊙∩□⊙⊂
  ⊓□ (□⊂ (□@+) ⊂)
)

ParseAt ← (
  # "A is at 10606,13707"
  °$"_ is at _,_"
  ⊙∩⋕
  ⊓□ (□⊂)
)

ParseBetween ← (
  # "Z is between X and Y"
  °$"_ is between _ and _"
  ⊓□ (□⊂ (□@/)⊂∩□)
)

Parse ← (
  &fras
  ⊸≠@\n
  ⊜□
  ≡⍣(ParseAt|ParseBetween|ParseFromX)
  map
)

Map ← Parse "Input.txt"

ReplaceElement ← (⨬(⊙◌|get) ⊸type)
ReplaceOperation ← |2 (
  ⊸(> 0 type°□)
  ⨬(°□
  | ⊸▽[0 1 1]°□
    ∩°□ ⊣⟜⊢
    ⊃(⊢⋅⋅⊙◌|ReplaceElement⊙⋅⋅∘|ReplaceElement⋅⊙⋅∘)
    ?
    ⊃(⊙⋅◌|˜ReplaceOperation Map⋅⋅∘|˜ReplaceOperation Map⋅⊙◌)
    ⊂⊂
  )
)

ReplaceOperation⊸get "SHOVEL" Map
# ⊸≡(type°□)
# ⌕[1 0 0 0 0]
