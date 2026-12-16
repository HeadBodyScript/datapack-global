# requires: #scaling RETURN = the default value * 100
# requires: constructor:this array = [{"type": "total_attack_damage", "scaling": 1.0, "sort": "additive"}]
# applies every object of the list to #scaling RETURN, from first to last. Returns the result * 100

# list is done (or was empty), a result can never be negative
execute unless data storage constructor:this array[0] if score #scaling RETURN matches ..-1 run return 0
execute unless data storage constructor:this array[0] run return run scoreboard players get #scaling RETURN

data modify storage constructor:this scaling set from storage constructor:this array[0]
data remove storage constructor:this array[0]

# #scaling.stat = the stat of the player || #scaling.effect = `scaling` * 100 (rounded, see _round)
execute store result score #scaling.stat LOCAL run function constructor:get_stat/_switch
execute store result score #scaling.effect LOCAL run data get storage constructor:this scaling.scaling 1000
scoreboard players operation #scaling.effect LOCAL += #5 CONST
scoreboard players operation #scaling.effect LOCAL /= #10 CONST

# #scaling LOCAL = stat * scaling * 100 (used to add or subtract)
# #scaling.percent LOCAL = stat * scaling as a whole % (used by every sort that works with a %)
scoreboard players operation #scaling LOCAL = #scaling.stat LOCAL
scoreboard players operation #scaling LOCAL *= #scaling.effect LOCAL
scoreboard players operation #scaling.percent LOCAL = #scaling LOCAL
scoreboard players operation #scaling.percent LOCAL /= #100 CONST

execute if data storage config:debug {debug:1b,calculation:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"storage":"constructor:this","nbt":"scaling"}," stat: ",{"score":{"objective":"LOCAL","name":"#scaling.stat"}}]

function constructor:component/_sort
return run function constructor:component/_scaling
