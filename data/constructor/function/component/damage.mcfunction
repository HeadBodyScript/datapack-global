# start a new list, damage is always macro[0] (crit appends itself after it)
data modify storage constructor:this macro set value []
data modify storage constructor:this macro append from storage config.constructor:template macro

# calculate from constructor:this stat.damage
data modify storage constructor:this macro[0].UUID set from storage constructor:this UUID
data modify storage constructor:this macro[0].type set from storage constructor:this stat.damage.type


# base value, RETURN can be modified inside of ./scaling || PARSE should not be modified and is used if the scaling increases the base value
execute store result score #scaling RETURN store result score #scaling PARSE run data get storage constructor:this stat.damage.value

data modify storage constructor:this array set from storage constructor:this stat.damage.scaling

# requires: constructor:this array 
# [{"type": "total_attack_damage", "scaling": 100},{"type": "accumulated_souls", "scaling": 10}]
# returns the modified value
execute store result storage constructor:this macro[0].value float 1 run return run function constructor:component/_scaling





# function constructor:component/scaling
# return run scoreboard players get #scaling RETURN