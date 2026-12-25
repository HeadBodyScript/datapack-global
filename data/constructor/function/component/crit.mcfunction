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

# calc.crit_damage = crit damage in % || calc.crit_count = how many times it crits
function constructor:component/crit/damage
execute store result storage constructor:this calc.crit_count int 1 run scoreboard players get #crit.count LOCAL
execute store result score #crit RETURN run compute default float constructor:component/crit

execute if data storage config:debug {debug:1b,calculation:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"misc.dimitra.crit_damage","with":[{"score":{"objective":"RETURN","name":"#crit"}}]}," * 100 (",{"storage":"constructor:this","nbt":"calc.crit_damage"},"% x",{"score":{"objective":"LOCAL","name":"#crit.count"}},")"]

# no bonus damage = the damage object stays as it is
execute unless score #crit RETURN matches 1.. run return 0
# no damage object to add the crit to (stat.damage.bool is false)
execute unless data storage constructor:this macro[-1] run return run scoreboard players get #crit RETURN

# add the crit to the damage object (macro[-1], added by component/damage) instead of adding a new object
# value = (damage * 100 + crit * 100) / 100 || damage_type stays the same || damage_sort = crit
# #damage.value LOCAL is set by component/damage
scoreboard players operation #crit.total LOCAL = #damage.value LOCAL
scoreboard players operation #crit.total LOCAL += #crit RETURN
execute store result storage constructor:this macro[-1].value float 0.01 run scoreboard players get #crit.total LOCAL
data modify storage constructor:this macro[-1].damage_sort set value "crit"
return run scoreboard players get #crit RETURN
