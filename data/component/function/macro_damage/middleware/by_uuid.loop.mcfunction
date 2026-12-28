# deals the first object of `constructor:this queue` to @s, then continues with the next one
execute store result storage constructor:this health float 1 run data get entity @s Health 1
# if the entity died before this constructor plays (died to the raw sword/arrow damage)
execute store result score #middelware.health LOCAL run data get storage constructor:this health 1000
execute unless score #middelware.health LOCAL matches 1.. run return fail

# take the first object out of the queue
data modify storage constructor:this middelware set from storage constructor:this queue[0]
data remove storage constructor:this queue[0]
# execute if data storage config:debug {debug:1b,middleware:1b} run tellraw @a ["Middleware: ",{translate:admin.debug.middleware.damage,with:[{"storage":"constructor:this","nbt":"middelware.UUID"},{"storage":"constructor:this","nbt":"middelware.value"},{"storage":"constructor:this","nbt":"middelware.damage_type"}]}]
execute if data storage config:debug {debug:1b,middleware:1b} run tellraw @a ["Middleware ",{"storage":"constructor:this","nbt":"middelware"}]

# check if health is smaller than the damage. Set damage as health to avoid a bug
execute unless predicate component:middleware.validate_value store result storage constructor:this middelware.value float 1 run data get entity @s Health 1
execute if predicate component:middleware run function component:macro_damage/default with storage constructor:this middelware

# check if health is less than 1 and execute the target
execute store result storage constructor:this health float 1 run data get entity @s Health 1
# execute if predicate component:middleware.validate_execute run data modify storage constructor:this middelware.value set value 2.0f
execute if predicate component:middleware.validate_execute run return run function component:macro_damage/callback/by_uuid with storage constructor:this middelware{"value": 2.0f}

execute if data storage constructor:this queue[0] run return run function component:macro_damage/middleware/by_uuid.loop
