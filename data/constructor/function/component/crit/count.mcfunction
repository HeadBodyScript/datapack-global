# returns how many times the damage crits, based on stat.crit.crit_chance.override

# fixed = always crit once
execute if data storage constructor:this stat.crit.crit_chance{override:"fixed"} run return 1

function constructor:component/crit/chance

# scaling / value = every 100% is a guaranteed crit, the remainder is a random chance (true = legacy "use value")
execute if data storage constructor:this stat.crit.crit_chance{override:"scaling"} run return run compute default float constructor:component/chance
execute if data storage constructor:this stat.crit.crit_chance{override:"value"} run return run compute default float constructor:component/chance
execute if data storage constructor:this stat.crit.crit_chance{override:true} run return run compute default float constructor:component/chance

# score (default) = traditional crit, max once
return run compute default float constructor:component/crit/once
