# every stat
execute if data storage constructor:this scaling{type:"ability_cooldown"} run return run function constructor:get_stat/ability_cooldown
execute if data storage constructor:this scaling{type:"ability_duration"} run return run function constructor:get_stat/ability_duration
execute if data storage constructor:this scaling{type:"ability_efficiency"} run return run function constructor:get_stat/ability_efficiency
execute if data storage constructor:this scaling{type:"ability_range"} run return run function constructor:get_stat/ability_range
execute if data storage constructor:this scaling{type:"ability_strength"} run return run function constructor:get_stat/ability_strength

execute if data storage constructor:this scaling{type:"status_chance"} run return run function constructor:get_stat/status_chance
execute if data storage constructor:this scaling{type:"status_damage"} run return run function constructor:get_stat/status_damage

execute if data storage constructor:this scaling{type:"crit_chance"} run return run function constructor:get_stat/crit_chance
execute if data storage constructor:this scaling{type:"crit_damage"} run return run function constructor:get_stat/crit_damage

execute if data storage constructor:this scaling{type:"base_attack_damage"} run return run function constructor:get_stat/total_armor
execute if data storage constructor:this scaling{type:"base_armor"} run return run function constructor:get_stat/total_armor
execute if data storage constructor:this scaling{type:"base_health"} run return run function constructor:get_stat/total_armor
execute if data storage constructor:this scaling{type:"base_attack_speed"} run return run function constructor:get_stat/total_armor

execute if data storage constructor:this scaling{type:"total_attack_damage"} run return run function constructor:get_stat/total_attack_damage
execute if data storage constructor:this scaling{type:"total_armor"} run return run function constructor:get_stat/total_armor
execute if data storage constructor:this scaling{type:"total_health"} run return run function constructor:get_stat/total_health

execute if data storage constructor:this scaling{type:"accumulated_souls"} run return run function constructor:get_stat/accumulated_souls
execute if data storage constructor:this scaling{type:"void_stacks"} run return run function constructor:get_stat/void_stacks
execute if data storage constructor:this scaling{type:"recursion"} run return run scoreboard players get #status.recursion RETURN
# execute if data storage constructor:this scaling{type:"on_hit"} run return run scoreboard players get #status.on_hit RETURN
# execute if data storage constructor:this scaling{type:"on_hit"} run return run function constructor:get_stat/on_hit
execute if data storage constructor:this scaling{type:"on_hit"} run return run data get storage constructor:this stat.on_hit.modified_value 1
return 0
