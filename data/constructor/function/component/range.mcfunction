# returns range * 100
data modify storage constructor:this calc set value {multiplier: 1.0, scaling: []}
data modify storage constructor:this calc.base set from storage constructor:this stat.range.value
data modify storage constructor:this array set value []
data modify storage constructor:this array set from storage constructor:this stat.range.scaling
function constructor:component/_scaling
return run compute default float constructor:component/range
