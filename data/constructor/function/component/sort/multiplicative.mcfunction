# "multiplicative" use #scaling LOCAL as a % to increase #scaling PARSE

# 50 (range)
# 50% increase of value (50) = 75

# #calculate.value PARSE
# #calculate.percent PARSE

# scaling LOCAL = percent
# #scaling PARSE = value
# say multiplicative
scoreboard players operation #calculate.percent PARSE = #scaling LOCAL
scoreboard players operation #calculate.value PARSE = #scaling PARSE

return run function component:calculate/percentage_sum
