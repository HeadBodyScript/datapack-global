# returns (default value + how many times the chance passed) * 100
# chance = every object of `scaling` added together: 250% = +2, and 50% chance for another +1

# #scaling RETURN = chance * 100, without `sort` everything is added together
scoreboard players set #scaling RETURN 0
data modify storage constructor:this array set value []
data modify storage constructor:this array set from storage constructor:this stat.recursion.scaling
data remove storage constructor:this array[].sort
execute store result score @s PARSE run function constructor:component/_scaling
scoreboard players operation @s PARSE /= #100 CONST
execute store result score #recursion LOCAL run function component:calculate/recursion
scoreboard players operation #recursion LOCAL *= #100 CONST

# default value
execute store result score #scaling RETURN run data get storage constructor:this stat.recursion.value 1000
function constructor:component/_round
scoreboard players operation #scaling RETURN += #recursion LOCAL
return run scoreboard players get #scaling RETURN
