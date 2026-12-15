# returns the crit chance in %, based on stat.crit.crit_chance.override

# value (true = legacy "use value")
execute if data storage constructor:this stat.crit.crit_chance{override:"value"} run return run data get storage constructor:this stat.crit.crit_chance.value
execute if data storage constructor:this stat.crit.crit_chance{override:true} run return run data get storage constructor:this stat.crit.crit_chance.value

# score (default)
execute unless data storage constructor:this stat.crit.crit_chance{override:"scaling"} run return run function constructor:get_stat/crit_chance

# scaling, an empty array only uses the base value
execute unless data storage constructor:this stat.crit.crit_chance.scaling[0] run return run data get storage constructor:this stat.crit.crit_chance.value
execute store result score #scaling RETURN store result score #scaling PARSE run data get storage constructor:this stat.crit.crit_chance.value
data modify storage constructor:this array set from storage constructor:this stat.crit.crit_chance.scaling
return run function constructor:component/_scaling
