# value = float
# type  = string
# UUID  = int
data remove storage config.constructor:template macro
data modify storage config.constructor:template macro set value {"value": 0.0, "type": "player_attack", "UUID": 0 }
data modify storage constructor:this macro set value []
# old macro
# data modify storage config.constructor:template macro set value {\
#   "damage": 0,  "damage_type":  "player_attack",\
#   "crit":   0,  "crit_type":    "player_attack",\
#   "UUID":   0\
# }




# data remove storage config.constructor:template_v_21 stat
# data modify storage config.constructor:template_v_21 stat set value {\
# 	"damage":         {"bool": false, "value": 0, "type": "player_attack", "scaling": [{"type": "total_attack_damage", "scaling": 0},{"type": "max_health", "scaling": 0}]},\
# 	"crit":           {"bool": false, "value": 0, "type": "player_attack", \
#         "crit_chance": {"value": 0, "override": false, "type": "crit_chance", "scaling": 100}, \
#         "crit_damage": {"value": 0, "override": false, "type": "crit_damage", "scaling": 100}},\
# 	"on_hit":      	  {"bool": false, "value": 0, "fixed": false},\
# 	"recursion":      {"bool": false, "value": 0, "type": "status_chance", "scaling": 100},\
# 	"cooldown":       {"bool": false, "value": 0, "type": "ability_cooldown", "scaling": 100},\
# 	"duration":       {"bool": false, "value": 0, "type": "ability_duration", "scaling": 100},\
# 	"range":          {"bool": false, "value": 0, "type": "ability_range", "scaling": 100},\
# 	"resource":       {"bool": false, "value": 0, "type": "ability_efficiency", "scaling": 100, "sort": "mana"},\
# 	"tags":           []\
# }

# "scaling": [{"type": "total_attack_damage", "scaling": 100, "sort":""}]

# crit override
# scaling = use scaling (value becomes the score that is used to determine how many times it crits )
# value = use value as a %
# score = use crit_chance (can only crit 1 time aka traditional crit)
# fixed = Always crit once (max once)
data remove storage config.constructor:template stat
data modify storage config.constructor:template stat set value {\
	"damage":         {"bool": false, "value": 0.0, "type": "player_attack", "scaling": []},\
	"crit":           {"bool": false, "value": 0.0, "type": "player_attack", \
        "crit_chance": {"value": 0, "override": "score", "scaling": [{"type": "crit_chance", "scaling": 100}]}, \
        "crit_damage": {"value": 0, "override": "score", "scaling": [{"type": "crit_damage", "scaling": 100}]}},\
	"on_hit":      	  {"bool": false, "value": 0, "fixed": false},\
	"recursion":      {"bool": false, "value": 0, "scaling": [{"type": "status_chance", "scaling": 100, "sort": "multiplicative"}]},\
	"cooldown":       {"bool": false, "value": 0, "scaling": [{"type": "ability_cooldown", "scaling": 100, "sort": "percentage_of"}]},\
	"duration":       {"bool": false, "value": 0, "scaling": [{"type": "ability_duration", "scaling": 100, "sort": "multiplicative"}]},\
	"range":          {"bool": false, "value": 0, "scaling": [{"type": "ability_range", "scaling": 100, "sort": "multiplicative"}]},\
	"resource":       {"bool": false, "value": 0, "scaling": [{"type": "ability_efficiency", "scaling": 100, "sort": "percentage_of"}], "sort": "mana"},\
	"tags":           []\
}

# data remove storage constructor:this return
# data modify storage constructor:this return set value {\
# 	"damage" :0.0\
# }

# in 1.26 change scaling to decimal (floats)
# this will simplify the calculation
# scaling is 1.5 (150%) 
# data remove storage config.constructor:template stat
# data modify storage config.constructor:template stat set value {\
# 	"damage":         {"bool": false, "value": 0.0, "type": "player_attack", "scaling": []},\
# 	"crit":           {"bool": false, "value": 0.0, "type": "player_attack", \
#         "crit_chance": {"value": 0.0, "override": "score", "scaling": [{"type": "crit_chance", "scaling": 1.0}]}, \
#         "crit_damage": {"value": 0.0, "override": "score", "scaling": [{"type": "crit_damage", "scaling": 1.0}]}},\
# 	"on_hit":      	  {"bool": false, "value": 0.0, "fixed": false},\
# 	"recursion":      {"bool": false, "value": 0.0, "scaling": [{"type": "status_chance", "scaling": 1.0, "sort": "multiplicative"}]},\
# 	"cooldown":       {"bool": false, "value": 0.0, "scaling": [{"type": "ability_cooldown", "scaling": 1.0, "sort": "percentage_of"}]},\
# 	"duration":       {"bool": false, "value": 0.0, "scaling": [{"type": "ability_duration", "scaling": 1.0, "sort": "multiplicative"}]},\
# 	"range":          {"bool": false, "value": 0.0, "scaling": [{"type": "ability_range", "scaling": 1.0, "sort": "multiplicative"}]},\
# 	"resource":       {"bool": false, "value": 0.0, "scaling": [{"type": "ability_efficiency", "scaling": 1.0, "sort": "percentage_of"}], "sort": "mana"},\
# 	"tags":           []\
# }

