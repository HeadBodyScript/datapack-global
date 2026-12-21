# increase with a %: value * (100 + percent) / 100
# 60 with 50 = 90 || 60 with -50 = 30
scoreboard players operation #scaling.percent LOCAL += #100 CONST
# a negative stat can remove 90% at most
execute if score #scaling.percent LOCAL matches ..9 run scoreboard players set #scaling.percent LOCAL 10
scoreboard players operation #scaling RETURN *= #scaling.percent LOCAL
scoreboard players operation #scaling RETURN /= #100 CONST
