# returns how many times the damage crits, based on stat.crit.crit_chance.override

# fixed = always crit once
execute if data storage constructor:this stat.crit.crit_chance{override:"fixed"} run return 1

# component:calculate/recursion and the random_chance predicate read the chance from @s PARSE
execute store result score @s PARSE run function constructor:component/crit/chance

# scaling / value = every 100% is a guaranteed crit, the remainder is a random chance (true = legacy "use value")
scoreboard players reset #calculate.recursion RETURN
execute if data storage constructor:this stat.crit.crit_chance{override:"scaling"} run return run function component:calculate/recursion
execute if data storage constructor:this stat.crit.crit_chance{override:"value"} run return run function component:calculate/recursion
execute if data storage constructor:this stat.crit.crit_chance{override:true} run return run function component:calculate/recursion

# score (default) = traditional crit, max once
execute if predicate component:random_chance.storage run return 1
return 0
