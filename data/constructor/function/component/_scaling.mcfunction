# requires: constructor:this array = [{"type": "total_attack_damage", "scaling": 1.0, "sort": "additive"}]
# requires: constructor:this calc.scaling = [] (every component resets calc before this)
# adds every object of the list to calc.scaling, with `stat` = the stat of the player and `sort_id` = the sort as a number
# the math happens in context_float_provider/scaling: a provider can not run get_stat or read a string, so that is done here

# list is done (or was empty). A provider can only read a fixed amount of objects
execute unless data storage constructor:this array[0] if data storage constructor:this calc.scaling[5] if data storage config:debug {debug:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"text":"scaling has more than 5 objects, only the first 5 are used: ","color":"red"},{"storage":"constructor:this","nbt":"calc.scaling"}]
execute unless data storage constructor:this array[0] run return 1

data modify storage constructor:this scaling set from storage constructor:this array[0]
data remove storage constructor:this array[0]

execute store result storage constructor:this scaling.stat int 1 run function constructor:get_stat/_switch
execute store result storage constructor:this scaling.sort_id int 1 run function constructor:component/_sort
data modify storage constructor:this calc.scaling append from storage constructor:this scaling

execute if data storage config:debug {debug:1b,calculation:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"storage":"constructor:this","nbt":"scaling"}]

return run function constructor:component/_scaling
