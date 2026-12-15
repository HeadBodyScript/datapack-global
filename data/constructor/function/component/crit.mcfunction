# Crit amplifies the value from damage `constructor:this stat.damage.modified_value` by the value from constructor:this stat.crit.crit_damage.value by X times
# X = crit_chance recursion (If crit_chance = 150% the damage will be amplified once and then 50% chance to be amplified again)

# crit override
# scaling = use scaling:[] (value becomes the score that is used to determine how many times it crits )
# value = use value as a %
# score = use crit_chance (can only crit 1 time aka traditional crit)
# fixed = Always crit once (max once)

# data remove storage config.constructor:template stat
# data modify storage config.constructor:template stat set value {\
# 	"damage":         {"bool": false, "value": 0.0, "type": "player_attack", "scaling": []},\
# 	"crit":           {"bool": false, "value": 0.0, "type": "player_attack", \
#         "crit_chance": {"value": 0, "override": "score", "scaling": [{"type": "crit_chance", "scaling": 100}]}, \
#         "crit_damage": {"value": 0, "override": "score", "scaling": [{"type": "crit_damage", "scaling": 100}]}},\
# 	"on_hit":      	  {"bool": false, "value": 0, "fixed": false},\
# 	"recursion":      {"bool": false, "value": 0, "scaling": [{"type": "status_chance", "scaling": 100, "sort": "multiplicative"}]},\
# 	"cooldown":       {"bool": false, "value": 0, "scaling": [{"type": "ability_cooldown", "scaling": 100, "sort": "percentage_of"}]},\
# 	"duration":       {"bool": false, "value": 0, "scaling": [{"type": "ability_duration", "scaling": 100, "sort": "multiplicative"}]},\
# 	"range":          {"bool": false, "value": 0, "scaling": [{"type": "ability_range", "scaling": 100, "sort": "multiplicative"}]},\
# 	"resource":       {"bool": false, "value": 0, "scaling": [{"type": "ability_efficiency", "scaling": 100, "sort": "percentage_of"}], "sort": "mana"},\
# 	"tags":           []\
# }

# returns the BONUS damage of the crit (damage * crit_damage% * X), 0 if it did not crit
# requires: constructor:this stat.damage.modified_value (run component/damage first)

# X = how many times it crits
execute store result score #crit.count LOCAL run function constructor:component/crit/count
execute unless score #crit.count LOCAL matches 1.. run return 0

# crit damage in %
execute store result score #crit.damage LOCAL run function constructor:component/crit/damage

# multiply everything before dividing, to not lose decimals on low damage
execute store result score #crit RETURN run data get storage constructor:this stat.damage.modified_value
scoreboard players operation #crit RETURN *= #crit.damage LOCAL
scoreboard players operation #crit RETURN *= #crit.count LOCAL
scoreboard players operation #crit RETURN /= #100 CONST

execute if data storage config:debug {debug:1b,calculation:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"misc.dimitra.crit_damage","with":[{"score":{"objective":"RETURN","name":"#crit"}}]}," (",{"score":{"objective":"LOCAL","name":"#crit.damage"}},"% x",{"score":{"objective":"LOCAL","name":"#crit.count"}},")"]

# no bonus damage = no entry in the list
execute unless score #crit RETURN matches 1.. run return 0

# add the crit as a new object to the list, macro[-1] = the object that was just added
data modify storage constructor:this macro append from storage config.constructor:template macro
data modify storage constructor:this macro[-1].UUID set from storage constructor:this UUID
data modify storage constructor:this macro[-1].type set from storage constructor:this stat.crit.type
execute store result storage constructor:this macro[-1].value float 1 run return run scoreboard players get #crit RETURN

