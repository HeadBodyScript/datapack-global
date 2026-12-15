# returns the crit damage in %, based on stat.crit.crit_damage.override
# "fixed" only has a meaning for crit_chance, here it behaves like score

# value (true = legacy "use value")
execute if data storage constructor:this stat.crit.crit_damage{override:"value"} run return run data get storage constructor:this stat.crit.crit_damage.value
execute if data storage constructor:this stat.crit.crit_damage{override:true} run return run data get storage constructor:this stat.crit.crit_damage.value

# score (default)
execute unless data storage constructor:this stat.crit.crit_damage{override:"scaling"} run return run function constructor:get_stat/crit_damage

# scaling, an empty array only uses the base value
execute unless data storage constructor:this stat.crit.crit_damage.scaling[0] run return run data get storage constructor:this stat.crit.crit_damage.value
execute store result score #scaling RETURN store result score #scaling PARSE run data get storage constructor:this stat.crit.crit_damage.value
data modify storage constructor:this array set from storage constructor:this stat.crit.crit_damage.scaling
return run function constructor:component/_scaling
