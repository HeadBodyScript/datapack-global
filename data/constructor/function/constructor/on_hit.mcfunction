execute if data storage constructor:this stat.on_hit{bool:1b} store result storage constructor:this stat.on_hit.modified_value int 1 run function constructor:component/on_hit
execute if data storage constructor:this stat.damage{bool:1b} store result storage constructor:this stat.damage.modified_value float 1 store result storage constructor:this macro.damage float 1 run function constructor:component/damage
execute if data storage constructor:this stat.crit{bool:1b} store result storage constructor:this macro.crit float 1 run function constructor:component/crit
return 1
