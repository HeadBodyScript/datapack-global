# returns range * 100
execute store result score #scaling RETURN run data get storage constructor:this stat.range.value 1000
function constructor:component/_round
data modify storage constructor:this array set value []
data modify storage constructor:this array set from storage constructor:this stat.range.scaling
return run function constructor:component/_scaling
