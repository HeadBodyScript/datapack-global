# returns ticks * 100. `value` is in seconds, multiplier 20 turns it into ticks
data modify storage constructor:this calc set value {multiplier: 20.0, scaling: []}
data modify storage constructor:this calc.base set from storage constructor:this stat.duration.value
data modify storage constructor:this array set value []
data modify storage constructor:this array set from storage constructor:this stat.duration.scaling
function constructor:component/_scaling
return run compute default float constructor:component/duration
