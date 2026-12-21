# `value` is in seconds, returns ticks * 100 (1000 * 20 = 20000)
execute store result score #scaling RETURN run data get storage constructor:this stat.cooldown.value 20000
function constructor:component/_round
data modify storage constructor:this array set value []
data modify storage constructor:this array set from storage constructor:this stat.cooldown.scaling
return run function constructor:component/_scaling
