# returns damage * 100, also adds the damage as a new object to the list `constructor:this macro`
data modify storage constructor:this calc set value {multiplier: 1.0, scaling: []}
data modify storage constructor:this calc.base set from storage constructor:this stat.damage.value
data modify storage constructor:this array set value []
data modify storage constructor:this array set from storage constructor:this stat.damage.scaling
function constructor:component/_scaling

# macro[-1] = the object that was just added
data modify storage constructor:this macro append from storage config.constructor:template macro
data modify storage constructor:this macro[-1].UUID set from storage constructor:this UUID
data modify storage constructor:this macro[-1].type set from storage constructor:this stat.damage.type
execute store result storage constructor:this macro[-1].value float 0.01 run return run compute default float constructor:component/damage
