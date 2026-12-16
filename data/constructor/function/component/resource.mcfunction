# returns cost * 100
# this only calculates the cost, component/resource/.switch removes it from the player
execute store result score #scaling RETURN run data get storage constructor:this stat.resource.value 1000
function constructor:component/_round
data modify storage constructor:this array set value []
data modify storage constructor:this array set from storage constructor:this stat.resource.scaling
return run function constructor:component/_scaling
