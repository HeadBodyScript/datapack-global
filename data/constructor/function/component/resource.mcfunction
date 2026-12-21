# returns cost * 100
# this only calculates the cost, component/resource/_pay removes it from the player
# efficiency can remove 90% at most and a cost is at least 1, see context_float_provider/component/resource
data modify storage constructor:this calc set value {multiplier: 1.0, scaling: []}
data modify storage constructor:this calc.base set from storage constructor:this stat.resource.value
data modify storage constructor:this array set value []
data modify storage constructor:this array set from storage constructor:this stat.resource.scaling
function constructor:component/_scaling
return run compute default float constructor:component/resource
