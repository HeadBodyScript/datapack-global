# the value becomes a % of itself: value * percent / 100
# 60 with 50 = 30 || 60 with 0 = 0
scoreboard players operation #scaling RETURN *= #scaling.percent LOCAL
scoreboard players operation #scaling RETURN /= #100 CONST
