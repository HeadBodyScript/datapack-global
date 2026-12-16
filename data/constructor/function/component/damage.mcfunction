# returns damage * 100, also adds the damage as a new object to the list `constructor:this macro`
execute store result score #scaling RETURN run data get storage constructor:this stat.damage.value 1000
function constructor:component/_round
data modify storage constructor:this array set value []
data modify storage constructor:this array set from storage constructor:this stat.damage.scaling

# macro[-1] = the object that was just added
data modify storage constructor:this macro append from storage config.constructor:template macro
data modify storage constructor:this macro[-1].UUID set from storage constructor:this UUID
data modify storage constructor:this macro[-1].type set from storage constructor:this stat.damage.type
execute store result storage constructor:this macro[-1].value float 0.01 run return run function constructor:component/_scaling
