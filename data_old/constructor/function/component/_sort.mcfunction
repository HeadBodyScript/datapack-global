# changes #scaling RETURN based on the `sort` of constructor:this scaling
# example: default value = 60, stat * scaling = 50
# subtractive            60 - 50             = 10
# multiplicative         60 + 50%            = 90
# multiplicative_inverse 60 - 50%            = 30
# percentage_of          50% of 60           = 30
# haste                  60 * 100 / (100+50) = 40
# additive (default)     60 + 50             = 110
execute if data storage constructor:this scaling{sort:"subtractive"} run return run scoreboard players operation #scaling RETURN -= #scaling LOCAL
execute if data storage constructor:this scaling{sort:"multiplicative"} run return run function constructor:component/sort/multiplicative
execute if data storage constructor:this scaling{sort:"multiplicative_inverse"} run return run function constructor:component/sort/multiplicative_inverse
execute if data storage constructor:this scaling{sort:"percentage_of"} run return run function constructor:component/sort/percentage_of
execute if data storage constructor:this scaling{sort:"haste"} run return run function constructor:component/sort/haste

# additive, also used if there is no (or an unknown) sort
scoreboard players operation #scaling RETURN += #scaling LOCAL
