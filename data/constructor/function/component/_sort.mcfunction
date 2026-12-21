# returns the `sort` of constructor:this scaling as a number, a provider can not read a string
# the math of every sort is in context_float_provider/scaling/step
# example: default value = 60, stat * scaling = 50
# 0 additive (default)     60 + 50             = 110
# 1 subtractive            60 - 50             = 10
# 2 multiplicative         60 + 50%            = 90
# 3 multiplicative_inverse 60 - 50%            = 30
# 4 percentage_of          50% of 60           = 30
# 5 haste                  60 * 100 / (100+50) = 40
execute if data storage constructor:this scaling{sort:"subtractive"} run return 1
execute if data storage constructor:this scaling{sort:"multiplicative"} run return 2
execute if data storage constructor:this scaling{sort:"multiplicative_inverse"} run return 3
execute if data storage constructor:this scaling{sort:"percentage_of"} run return 4
execute if data storage constructor:this scaling{sort:"haste"} run return 5

# additive, also used if there is no (or an unknown) sort
return 0
