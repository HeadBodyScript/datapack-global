execute store result storage constructor:this health float 1 run data get entity @s Health 1
# if the entity died before this constructor plays (died the the raw sword/arrow damage)
execute if predicate component:middleware.validate_execute run return fail
data modify storage constructor:this by_uuid set from storage constructor:this macro[0]
execute if data storage config:debug {debug:1b,middleware:1b} run tellraw @a [{translate:admin.debug.middleware.damage,with:[{"storage":"constructor:this","nbt":"by_uuid.UUID"},{"storage":"constructor:this","nbt":"by_uuid.value"},{"storage":"constructor:this","nbt":"by_uuid.type"}]}]

# check if health is smaller than the damage. Set damage as health to avoid a bug
execute unless predicate component:middleware.validate_value store result storage constructor:this by_uuid.value float 1 run data get entity @s Health 1
execute unless predicate component:middleware run function component:macro_damage/default with storage constructor:this by_uuid

# check if health is less than 1 and execute the target
execute store result storage constructor:this health float 1 run data get entity @s Health 1
execute if predicate component:middleware.validate_execute run return run function component:macro_damage/callback/by_uuid with storage constructor:this by_uuid{value:2.0}

data remove storage constructor:this by_uuid[0]
execute if data storage constructor:this by_uuid[0] run return run function component:macro_damage/middleware/by_uuid

# assumes it's an empty list
# data remove storage constructor:this macro
# data modify storage constructor:this macro set value []
