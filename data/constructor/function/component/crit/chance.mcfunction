# returns the crit chance as a whole %, based on stat.crit.crit_chance.override

# value (true = old name for this)
execute if data storage constructor:this stat.crit.crit_chance{override:"value"} run return run data get storage constructor:this stat.crit.crit_chance.value
execute if data storage constructor:this stat.crit.crit_chance{override:true} run return run data get storage constructor:this stat.crit.crit_chance.value

# score (default)
execute unless data storage constructor:this stat.crit.crit_chance{override:"scaling"} run return run function constructor:get_stat/crit_chance

# scaling
execute store result score #scaling RETURN run data get storage constructor:this stat.crit.crit_chance.value 1000
function constructor:component/_round
data modify storage constructor:this array set value []
data modify storage constructor:this array set from storage constructor:this stat.crit.crit_chance.scaling
execute store result score #scaling RETURN run function constructor:component/_scaling
scoreboard players operation #scaling RETURN /= #100 CONST
return run scoreboard players get #scaling RETURN
