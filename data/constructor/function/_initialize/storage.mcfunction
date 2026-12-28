# everything in this file is explained in constructor/README.md

# object that gets added to the list `constructor:this macro`
# value = float || damage_type = string || damage_sort = string || UUID = int
# the damage dealt is `global:<damage_type>/<damage_sort>`
# damage_sort: default, crit (set by component/crit), on_hit
data remove storage config.constructor:template macro
data modify storage config.constructor:template macro set value {"value": 0.0, "damage_type": "player_attack", "damage_sort": "default", "UUID": 0 }
data modify storage constructor:this macro set value []

# scaling is a float: 1.0 = 100% of the stat, 1.5 = 150% of the stat
# sort: additive (default), subtractive, multiplicative, multiplicative_inverse, percentage_of, haste

# crit override
# scaling = use `value` and `scaling`, every 100% crit_chance = 1 crit
# value = use `value` as a %, every 100% crit_chance = 1 crit
# score = use the stat of the player (can only crit 1 time aka traditional crit)
# fixed = always crit once (only for crit_chance)
data remove storage constructor:config default
data modify storage constructor:config default set value {\
	"damage":         {"bool": false, "value": 0.0, "modified_value": 0.0, "damage_type": "player_attack", "damage_sort": "default", "scaling": []},\
	"crit":           {"bool": false, "value": 0.0, "modified_value": 0.0, \
        "crit_chance": {"value": 0.0, "override": "score", "scaling": [{"type": "crit_chance", "scaling": 1.0}]}, \
        "crit_damage": {"value": 0.0, "override": "score", "scaling": [{"type": "crit_damage", "scaling": 1.0}]}},\
	"on_hit":      	  {"bool": false, "value": 0.0, "modified_value": 0.0, "fixed": false},\
	"recursion":      {"bool": false, "value": 0.0, "modified_value": 0.0, "scaling": [{"type": "status_chance", "scaling": 1.0, "sort": "additive"}]},\
	"cooldown":       {"bool": false, "value": 0.0, "modified_value": 0.0, "scaling": [{"type": "ability_cooldown", "scaling": 1.0, "sort": "haste"}]},\
	"duration":       {"bool": false, "value": 0.0, "modified_value": 0.0, "scaling": [{"type": "ability_duration", "scaling": 1.0, "sort": "multiplicative"}]},\
	"range":          {"bool": false, "value": 0.0, "modified_value": 0.0, "scaling": [{"type": "ability_range", "scaling": 1.0, "sort": "multiplicative"}]},\
	"resource":       {"bool": false, "value": 0.0, "modified_value": 0.0, "scaling": [{"type": "ability_efficiency", "scaling": 1.0, "sort": "multiplicative_inverse"}], "sort": "mana"},\
	"tags":           []\
}
