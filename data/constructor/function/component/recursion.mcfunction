# returns (default value + how many times the chance passed) * 100
# chance = every object of `scaling` added together, `sort` is ignored: 250% = +2, and 50% chance for another +1
data modify storage constructor:this calc set value {multiplier: 1.0, scaling: []}
data modify storage constructor:this array set value []
data modify storage constructor:this array set from storage constructor:this stat.recursion.scaling
function constructor:component/_scaling
return run compute default float constructor:component/recursion
