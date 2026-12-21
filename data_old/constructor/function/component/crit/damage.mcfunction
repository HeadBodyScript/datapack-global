# returns the crit damage as a whole %, based on stat.crit.crit_damage.override
# "fixed" only has a meaning for crit_chance, here it behaves like score

# value (true = old name for this)
execute if data storage constructor:this stat.crit.crit_damage{override:"value"} run return run data get storage constructor:this stat.crit.crit_damage.value
execute if data storage constructor:this stat.crit.crit_damage{override:true} run return run data get storage constructor:this stat.crit.crit_damage.value

# score (default)
execute unless data storage constructor:this stat.crit.crit_damage{override:"scaling"} run return run function constructor:get_stat/crit_damage

# scaling
execute store result score #scaling RETURN run data get storage constructor:this stat.crit.crit_damage.value 1000
function constructor:component/_round
data modify storage constructor:this array set value []
data modify storage constructor:this array set from storage constructor:this stat.crit.crit_damage.scaling
execute store result score #scaling RETURN run function constructor:component/_scaling
scoreboard players operation #scaling RETURN /= #100 CONST
return run scoreboard players get #scaling RETURN
