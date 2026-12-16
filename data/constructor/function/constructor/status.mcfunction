# clear the damage list of the previous constructor
data remove storage constructor:this macro[]
execute store result storage constructor:this UUID int 1 store result storage constructor:this stat.macro.UUID int 1 run scoreboard players get @s player.global.uuid

execute as @s[advancements={status_effect_dimitra:double_damage=true}] store result storage constructor:this stat.damage.value float 1 run data get storage constructor:this stat.damage.value 1.2

execute if data storage constructor:this stat.recursion{bool:1b} store result storage constructor:this stat.recursion.modified_value int 1 store result score #status.recursion RETURN run function constructor:component/recursion
execute if data storage constructor:this stat.damage{bool:1b} store result storage constructor:this stat.damage.modified_value float 1 run function constructor:component/damage
execute if data storage constructor:this stat.crit{bool:1b} store result storage constructor:this stat.crit.modified_value float 1 run function constructor:component/crit
execute if data storage constructor:this stat.cooldown{bool:1b} store result storage constructor:this stat.cooldown.modified_value int 1 run function constructor:component/cooldown
execute if data storage constructor:this stat.duration{bool:1b} store result storage constructor:this stat.duration.modified_value int 1 store result score #status.duration RETURN run function constructor:component/duration

return 1