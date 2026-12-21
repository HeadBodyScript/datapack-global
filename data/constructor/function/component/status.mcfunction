# returns how many times the status_chance of the player passed: 250% = 2, and 50% chance for another 1
execute store result storage constructor:this calc.chance float 1 run function constructor:get_stat/status_chance
return run compute default float constructor:component/chance
