# constructor needs to be executed as the player that used the enchantment or deals the damage
# requires: constructor:this stat (see README.md)
# returns 1. Fails if the player can not pay the cost, nothing else is calculated then
function constructor:constructor/enchantment/_setup

execute if data storage constructor:this enchantments{"arcane_dimitra:passive/arcane_transmutation":1} run data modify storage constructor:this stat.damage.type set value "magic"
execute if data storage constructor:this enchantments{"arcane_dimitra:passive/arcane_transmutation":1} run data modify storage constructor:this stat.crit.type set value "magic"

data modify storage global:success success set value 1b

# #constructor.resource LOCAL = cost as a whole number, this is what the player pays
execute if data storage constructor:this stat.resource{bool:1b} store result storage constructor:this stat.resource.modified_value float 0.01 run function constructor:component/resource
execute if data storage constructor:this stat.resource{bool:1b} store result score #constructor.resource LOCAL run data get storage constructor:this stat.resource.modified_value

# #constructor.paid LOCAL = 0 if the player does not have enough
scoreboard players set #constructor.paid LOCAL 1
execute if data storage constructor:this stat.resource{bool:1b} store result score #constructor.paid LOCAL run function constructor:component/resource/_pay
execute if score #constructor.paid LOCAL matches 0 run data modify storage global:success success set value 0b
execute if score #constructor.paid LOCAL matches 0 run return fail

# function constructor:tags/get_type.ability
# function constructor:tags/get_type.weapon.pre

function constructor:constructor/enchantment/_calculate

execute if data storage config:debug {debug:1b,combat_log:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"misc.dimitra.recursion",with:[{"storage":"constructor:this","nbt":"stat.recursion.modified_value"}]},{"translate":"misc.dimitra.on_hit",with:[{"storage":"constructor:this","nbt":"stat.on_hit.modified_value"}]},{"translate":"misc.dimitra.damage",with:[{"storage":"constructor:this","nbt":"stat.damage.modified_value"}]},{"translate":"misc.dimitra.crit_damage",with:[{"storage":"constructor:this","nbt":"stat.crit.modified_value"}]},{"translate":"misc.dimitra.cooldown",with:[{"storage":"constructor:this","nbt":"stat.cooldown.modified_value"}]},{"translate":"misc.dimitra.duration",with:[{"storage":"constructor:this","nbt":"stat.duration.modified_value"}]},{"translate":"misc.dimitra.range",with:[{"storage":"constructor:this","nbt":"stat.range.modified_value"}]}]

# function constructor:tags/get_type.weapon.post

return 1
