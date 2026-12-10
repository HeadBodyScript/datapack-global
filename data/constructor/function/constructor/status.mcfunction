data remove storage constructor:this macro
data modify storage constructor:this macro set from storage config.constructor:template macro
execute store result storage constructor:this stat.macro.UUID int 1 store result storage constructor:this macro.UUID int 1 run scoreboard players get @s player.global.uuid

# data modify storage constructor:this macro.damage_type set from storage constructor:this stat.damage.type
# data modify storage constructor:this macro.crit_type set from storage constructor:this stat.crit.type

execute as @s[advancements={status_effect_dimitra:double_damage=true}] store result storage constructor:this stat.damage.value float 1 run data get storage constructor:this stat.damage.value 1.2


execute if data storage constructor:this stat.recursion{bool:1b} store result storage constructor:this stat.recursion.modified_value int 1 store result score #status.recursion RETURN run function constructor:component/recursion
# execute if data storage constructor:this stat.on_hit{bool:1b} store result storage constructor:this stat.on_hit.modified_value int 1 run function constructor:component/on_hit
execute if data storage constructor:this stat.damage{bool:1b} store result storage constructor:this stat.damage.modified_value float 1 store result storage constructor:this macro.damage float 1 run function constructor:component/damage
execute if data storage constructor:this stat.crit{bool:1b} store result storage constructor:this stat.crit.modified_value float 1 store result storage constructor:this macro.crit float 1 run function constructor:component/crit
execute if data storage constructor:this stat.cooldown{bool:1b} store result storage constructor:this stat.cooldown.modified_value int 1 run function constructor:component/cooldown
execute if data storage constructor:this stat.duration{bool:1b} store result storage constructor:this stat.duration.modified_value int 1 store result score #status.duration RETURN run function constructor:component/duration
# execute if data storage constructor:this stat.range{bool:1b} store result storage constructor:this stat.range.modified_value int 1 run function constructor:component/range

# execute as @s[advancements={skill_dimitra:temp/damage/freeze_bonus_damage=true}] store result storage constructor:this stat.damage.modified_value int 1 store result storage constructor:this macro.damage float 1 run data get storage constructor:this macro.damage 1.2

execute if data storage config:debug {debug:1b,combat_log:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"misc.dimitra.recursion",with:[{"storage":"constructor:this","nbt":"stat.recursion.modified_value"}]}]
# execute if data storage config:debug {debug:1b,combat_log:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"misc.dimitra.on_hit",with:[{"storage":"constructor:this","nbt":"stat.on_hit.modified_value"}]}]
execute if data storage config:debug {debug:1b,combat_log:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"misc.dimitra.damage",with:[{"storage":"constructor:this","nbt":"stat.damage.modified_value"}]}]
execute if data storage config:debug {debug:1b,combat_log:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"misc.dimitra.crit_damage",with:[{"storage":"constructor:this","nbt":"stat.crit.modified_value"}]}]
execute if data storage config:debug {debug:1b,combat_log:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"misc.dimitra.cooldown",with:[{"storage":"constructor:this","nbt":"stat.cooldown.modified_value"}]}]
execute if data storage config:debug {debug:1b,combat_log:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"misc.dimitra.duration",with:[{"storage":"constructor:this","nbt":"stat.duration.modified_value"}]}]
# execute if data storage config:debug {debug:1b,combat_log:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"misc.dimitra.range",with:[{"storage":"constructor:this","nbt":"stat.range.modified_value"}]}]

return 1