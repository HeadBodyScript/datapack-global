# requires PARSE to be set in the constructor
execute if data storage constructor:this scaling{type:"parse"} run return run scoreboard players get #constructor.get_stat.PARSE PARSE

# returns the stat (whole number) that belongs to constructor:this scaling.type
# abilities
execute if data storage constructor:this scaling{type:"ability_cooldown"} run return run function constructor:get_stat/ability_cooldown
execute if data storage constructor:this scaling{type:"ability_duration"} run return run function constructor:get_stat/ability_duration
execute if data storage constructor:this scaling{type:"ability_efficiency"} run return run function constructor:get_stat/ability_efficiency
execute if data storage constructor:this scaling{type:"ability_range"} run return run function constructor:get_stat/ability_range
execute if data storage constructor:this scaling{type:"ability_strength"} run return run function constructor:get_stat/ability_strength

# status effects
execute if data storage constructor:this scaling{type:"status_chance"} run return run function constructor:get_stat/status_chance
execute if data storage constructor:this scaling{type:"status_damage"} run return run function constructor:get_stat/status_damage
execute if data storage constructor:this scaling{type:"status_duration"} run return run function constructor:get_stat/status_duration

# crit
execute if data storage constructor:this scaling{type:"crit_chance"} run return run function constructor:get_stat/crit_chance
execute if data storage constructor:this scaling{type:"crit_damage"} run return run function constructor:get_stat/crit_damage

# attributes: base = without modifiers || bonus = only the modifiers || total = both
execute if data storage constructor:this scaling{type:"base_attack_damage"} run return run function constructor:get_stat/base_attack_damage
execute if data storage constructor:this scaling{type:"base_armor"} run return run function constructor:get_stat/base_armor
execute if data storage constructor:this scaling{type:"base_health"} run return run function constructor:get_stat/base_health
execute if data storage constructor:this scaling{type:"base_attack_speed"} run return run function constructor:get_stat/base_attack_speed

execute if data storage constructor:this scaling{type:"bonus_attack_damage"} run return run function constructor:get_stat/bonus_attack_damage
execute if data storage constructor:this scaling{type:"bonus_health"} run return run function constructor:get_stat/bonus_health

execute if data storage constructor:this scaling{type:"total_attack_damage"} run return run function constructor:get_stat/total_attack_damage
execute if data storage constructor:this scaling{type:"attack_damage"} run return run function constructor:get_stat/total_attack_damage
execute if data storage constructor:this scaling{type:"total_armor"} run return run function constructor:get_stat/total_armor
execute if data storage constructor:this scaling{type:"total_health"} run return run function constructor:get_stat/total_health
execute if data storage constructor:this scaling{type:"max_health"} run return run function constructor:get_stat/total_health
execute if data storage constructor:this scaling{type:"total_attack_speed"} run return run function constructor:get_stat/attack_speed
execute if data storage constructor:this scaling{type:"attack_speed"} run return run function constructor:get_stat/attack_speed
execute if data storage constructor:this scaling{type:"ranged_damage"} run return run function constructor:get_stat/ranged_damage

# counters
execute if data storage constructor:this scaling{type:"accumulated_souls"} run return run function constructor:get_stat/accumulated_souls
execute if data storage constructor:this scaling{type:"void_stacks"} run return run function constructor:get_stat/void_stacks

# results of this constructor, can only be used by a component that is calculated later (see constructor/_calculate)
execute if data storage constructor:this scaling{type:"recursion"} run return run data get storage constructor:this stat.recursion.modified_value
execute if data storage constructor:this scaling{type:"on_hit"} run return run data get storage constructor:this stat.on_hit.modified_value

# unknown type
execute if data storage config:debug {debug:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"text":"Unknown scaling type: ","color":"red"},{"storage":"constructor:this","nbt":"scaling.type"}]
return 0
