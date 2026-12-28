# deals every object in the list `constructor:this macro` to @s
# [{"value": 10.0, "damage_type": "player_attack", "damage_sort": "default", "UUID": 1},{"value": 15.0, "damage_type": "magic", "damage_sort": "crit", "UUID": 1}]
# every object deals `global:<damage_type>/<damage_sort>`

# loop through a copy, the same macro can be used on multiple targets
data remove storage constructor:this queue
data modify storage constructor:this queue set from storage constructor:this macro
# data modify storage constructor:this queue set value [{"value": 1.0, "damage_type": "player_attack", "damage_sort": "default", "UUID": 1},{"value": 2.0, "damage_type": "magic", "damage_sort": "crit", "UUID": 1},{"value": 1.0, "damage_type": "player_attack", "damage_sort": "default", "UUID": 1},{"value": 2.0, "damage_type": "magic", "damage_sort": "crit", "UUID": 1}]
execute if data storage config:debug {debug:1b,middleware:1b} run tellraw @a ["Queue ",{"storage":"constructor:this","nbt":"queue"}]
execute if data storage constructor:this queue[0] run return run function component:macro_damage/middleware/by_uuid.loop
