# returns the BONUS damage of the crit * 100 (damage * crit_damage% * X), 0 if it did not crit
# X = how many times it crits. With "override": "scaling" or "value" a crit_chance of 150% = 1 crit and 50% chance for another one
# requires: constructor:this stat.damage.modified_value (run component/damage first)

# crit override
# scaling = use `value` and `scaling`
# value   = use `value` as a % (true = old name for this)
# score   = use the stat of the player, can only crit 1 time aka traditional crit (default)
# fixed   = always crit 1 time (only for crit_chance)

execute store result score #crit.count LOCAL run function constructor:component/crit/count
execute unless score #crit.count LOCAL matches 1.. run return 0

# crit damage in %
execute store result score #crit.damage LOCAL run function constructor:component/crit/damage

# damage * 100 (rounded, see _round)
execute store result score #crit RETURN run data get storage constructor:this stat.damage.modified_value 1000
scoreboard players operation #crit RETURN += #5 CONST
scoreboard players operation #crit RETURN /= #10 CONST

scoreboard players operation #crit RETURN *= #crit.damage LOCAL
scoreboard players operation #crit RETURN /= #100 CONST
scoreboard players operation #crit RETURN *= #crit.count LOCAL

execute if data storage config:debug {debug:1b,calculation:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"misc.dimitra.crit_damage","with":[{"score":{"objective":"RETURN","name":"#crit"}}]}," * 100 (",{"score":{"objective":"LOCAL","name":"#crit.damage"}},"% x",{"score":{"objective":"LOCAL","name":"#crit.count"}},")"]

# no bonus damage = no entry in the list
execute unless score #crit RETURN matches 1.. run return 0

# add the crit as a new object to the list, macro[-1] = the object that was just added
data modify storage constructor:this macro append from storage config.constructor:template macro
data modify storage constructor:this macro[-1].UUID set from storage constructor:this UUID
data modify storage constructor:this macro[-1].type set from storage constructor:this stat.crit.type
execute store result storage constructor:this macro[-1].value float 0.01 run return run scoreboard players get #crit RETURN
