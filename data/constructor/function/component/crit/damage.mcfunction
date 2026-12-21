# sets constructor:this calc.crit_damage = the crit damage in %, based on stat.crit.crit_damage.override
# "fixed" only has a meaning for crit_chance, here it behaves like score
data modify storage constructor:this calc.crit_damage set value 0.0

# value (true = old name for this)
execute if data storage constructor:this stat.crit.crit_damage{override:"value"} run return run data modify storage constructor:this calc.crit_damage set from storage constructor:this stat.crit.crit_damage.value
execute if data storage constructor:this stat.crit.crit_damage{override:true} run return run data modify storage constructor:this calc.crit_damage set from storage constructor:this stat.crit.crit_damage.value

# score (default)
execute unless data storage constructor:this stat.crit.crit_damage{override:"scaling"} store result storage constructor:this calc.crit_damage float 1 run function constructor:get_stat/crit_damage
execute unless data storage constructor:this stat.crit.crit_damage{override:"scaling"} run return 1

# scaling: value + scaling, the same as the other components
data modify storage constructor:this calc set value {multiplier: 1.0, scaling: []}
data modify storage constructor:this calc.base set from storage constructor:this stat.crit.crit_damage.value
data modify storage constructor:this array set value []
data modify storage constructor:this array set from storage constructor:this stat.crit.crit_damage.scaling
function constructor:component/_scaling
execute store result storage constructor:this calc.crit_damage float 0.01 run compute default float constructor:component/crit/damage
return 1
