# positive: value * 100 / (100 + haste)
# 60 with 50 = 40 || 60 with 100 = 30, never reaches 0
execute if score #scaling.percent LOCAL matches 0.. run scoreboard players operation #scaling.percent LOCAL += #100 CONST
execute if score #scaling.percent LOCAL matches 100.. run scoreboard players operation #scaling RETURN *= #100 CONST
execute if score #scaling.percent LOCAL matches 100.. run return run scoreboard players operation #scaling RETURN /= #scaling.percent LOCAL

# negative: the same in reverse, value * (100 + -haste) / 100
# 60 with -50 = 90 || 60 with -100 = 120 (the positive formula would divide by 0 at -100)
scoreboard players operation #scaling.factor LOCAL = #100 CONST
scoreboard players operation #scaling.factor LOCAL -= #scaling.percent LOCAL
scoreboard players operation #scaling RETURN *= #scaling.factor LOCAL
scoreboard players operation #scaling RETURN /= #100 CONST
