# deals every object in the list `constructor:this macro` to @s
# [{"value": 10.0, "type": "player_attack", "UUID": 1},{"value": 5.0, "type": "player_attack", "UUID": 1}]

# loop through a copy, the same macro can be used on multiple targets
data remove storage constructor:this queue
data modify storage constructor:this queue set from storage constructor:this macro
execute if data storage config:debug {debug:1b,middleware:1b} run tellraw @a [{"storage":"constructor:this","nbt":"queue"}]
execute if data storage constructor:this queue[0] run return run function component:macro_damage/middleware/by_uuid.loop
