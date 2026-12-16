# the reverse of multiplicative, decrease with a %: value * (100 - percent) / 100
# 100 with 50 = 50 || 100 with -50 = 150 || 100 or more = 0
scoreboard players operation #scaling.factor LOCAL = #100 CONST
scoreboard players operation #scaling.factor LOCAL -= #scaling.percent LOCAL
execute if score #scaling.factor LOCAL matches ..-1 run scoreboard players set #scaling.factor LOCAL 0
scoreboard players operation #scaling RETURN *= #scaling.factor LOCAL
scoreboard players operation #scaling RETURN /= #100 CONST
