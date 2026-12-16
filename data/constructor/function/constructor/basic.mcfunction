# clear the damage list of the previous constructor
data remove storage constructor:this macro[]
execute store result storage constructor:this UUID int 1 run scoreboard players get @s player.global.uuid
execute if data storage constructor:this stat.recursion{bool:1b} store result storage constructor:this stat.recursion.modified_value int 1 run function constructor:component/recursion
execute if data storage constructor:this stat.on_hit{bool:1b} store result storage constructor:this stat.on_hit.modified_value int 1 run function constructor:component/on_hit
execute if data storage constructor:this stat.damage{bool:1b} store result storage constructor:this stat.damage.modified_value float 1 run function constructor:component/damage
execute if data storage constructor:this stat.crit{bool:1b} store result storage constructor:this stat.crit.modified_value float 1 run function constructor:component/crit
execute if data storage constructor:this stat.cooldown{bool:1b} store result storage constructor:this stat.cooldown.modified_value int 1 run function constructor:component/cooldown
execute if data storage constructor:this stat.duration{bool:1b} store result storage constructor:this stat.duration.modified_value int 1 run function constructor:component/duration
execute if data storage constructor:this stat.range{bool:1b} store result storage constructor:this stat.range.modified_value int 1 run function constructor:component/range
return 1
