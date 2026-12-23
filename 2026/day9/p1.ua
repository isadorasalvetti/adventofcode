# | top and bottom
# - left and right
# F botttom right
# 7 bottom left
# L top right
# J top left

Costs ← (
  [2 3 5 7 11 13 0 0]
  "|-F7LJ#."
  map
)

TopOpen ← ".F7|"
ROpen   ← ".J7-"
BotOpen ← ".LJ|"
LOpen   ← ".LF-"

OpeningToLetterMap ← (
  "|-F7LJ" # [TopOpen LOpen BotOpen ROpen]
  [[1 0 1 0][0 1 0 1][0 0 1 1][0 1 1 0][1 0 0 1][1 1 0 0]]
  map
)

# ...#..
# ......
# F...F.
# L..7..
# ......
# ...#..

Parse ← (
  &fras
  ⊸≠@\n
  ⊜∘
)

AddBoundary ← (
  ≡(˜⊂"#"(⊂"#"))
  ⊸△
  ˜↯ @# ⊣
  ⟜˜⊂
  ⊂ ¤
)

IsDecided ← (=2(/+))

GetOpenings ← (
  ⊡[[0 1][1 0][2 1][1 2]]
  [TopOpen LOpen BotOpen ROpen]
  ≡˜∊
  ≡(/+)
)

GetObligatoryConnections ← (
  ⊡[[0 1][1 0][2 1][1 2]]
  [TopOpen LOpen BotOpen ROpen]
  ≡(↘1)
  ≡˜∊
  ≡(/+)
)

FindAndReplace ← (
  ⊸⊡[1 1]
  ⨬(⊡[1 1]
  | ⊸GetOpenings
    ⨬(GetObligatoryConnections⋅|∘) ⊸IsDecided
    ⨬(@.◌|˜get OpeningToLetterMap) ⊸IsDecided
  ) (=@.)
)

DoStep ← (
  AddBoundary
  ⧈∘ 3_3
  ≡≡FindAndReplace
)

TestSpot ← (
  AddBoundary
  ⧈∘ 3_3
  ⊡ [1 4]
  ⊸FindAndReplace
)

ComputeCost ← (
  ≡≡(˜get Costs)
  ⊸(△
    ⟜(×1000⇡⊣)
    ⟜↯
    ⇡⊢
    ≡+
    +1)
  ×
  /+ ♭
)

Solve ← (
  Parse "sample.txt"
  ⟜DoStep
  ⍢(⟜DoStep⋅|(≠∩□))
  ComputeCost⋅
)

Solve
