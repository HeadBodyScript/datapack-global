# requires: @s PARSE = chance in %
# returns how many times the chance passed: 250% = 2, and 50% chance for another 1
# same result as looping (check the chance, remove 100, repeat), but every 100% always passes so only the remainder needs a check
scoreboard players set #calculate.recursion RETURN 0
execute unless score @s PARSE matches 1.. run return 0

scoreboard players operation #calculate.recursion RETURN = @s PARSE
scoreboard players operation #calculate.recursion RETURN /= #100 CONST

# remainder
scoreboard players operation #calculate LOCAL = @s PARSE
scoreboard players operation #calculate LOCAL %= #100 CONST
execute store result score #calculate.random LOCAL run random value 1..100
execute if score #calculate.random LOCAL <= #calculate LOCAL run scoreboard players add #calculate.recursion RETURN 1
return run scoreboard players get #calculate.recursion RETURN
