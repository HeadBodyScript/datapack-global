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


# Crit amplifies the value from damage `constructor:this stat.damage.modified_value` by the value from constructor:this stat.crit.crit_damage.value by X times
# X = crit_chance recursion (If crit_chance = 150% the damage will be amplified once and then 50% chance to be amplified again)