# clear the damage list of the previous constructor
data remove storage constructor:this macro[]
execute store result storage constructor:this UUID int 1 store result storage constructor:this stat.macro.UUID int 1 run scoreboard players get @s player.global.uuid

execute if data storage constructor:this stat.on_hit{bool:1b} store result storage constructor:this stat.on_hit.modified_value int 1 run function constructor:component/on_hit
execute if data storage constructor:this stat.damage{bool:1b} store result storage constructor:this stat.damage.modified_value float 1 run function constructor:component/damage
execute if data storage constructor:this stat.crit{bool:1b} store result storage constructor:this stat.crit.modified_value float 1 run function constructor:component/crit
return 1
