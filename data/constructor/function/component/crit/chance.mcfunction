# sets constructor:this calc.chance = the crit chance in %, based on stat.crit.crit_chance.override
data modify storage constructor:this calc.chance set value 0.0

# value (true = old name for this)
execute if data storage constructor:this stat.crit.crit_chance{override:"value"} run return run data modify storage constructor:this calc.chance set from storage constructor:this stat.crit.crit_chance.value
execute if data storage constructor:this stat.crit.crit_chance{override:true} run return run data modify storage constructor:this calc.chance set from storage constructor:this stat.crit.crit_chance.value

# score (default)
execute unless data storage constructor:this stat.crit.crit_chance{override:"scaling"} store result storage constructor:this calc.chance float 1 run function constructor:get_stat/crit_chance
execute unless data storage constructor:this stat.crit.crit_chance{override:"scaling"} run return 1

# scaling: value + scaling, the same as the other components
data modify storage constructor:this calc set value {multiplier: 1.0, scaling: []}
data modify storage constructor:this calc.base set from storage constructor:this stat.crit.crit_chance.value
data modify storage constructor:this array set value []
data modify storage constructor:this array set from storage constructor:this stat.crit.crit_chance.scaling
function constructor:component/_scaling
execute store result storage constructor:this calc.chance float 0.01 run compute default float constructor:component/crit/chance
return 1
