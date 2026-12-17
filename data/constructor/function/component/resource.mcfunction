# returns cost * 100
# this only calculates the cost, component/resource/_pay removes it from the player
execute store result score #scaling RETURN run data get storage constructor:this stat.resource.value 1000
function constructor:component/_round

# efficiency can remove 90% at most, and an ability with a cost always costs at least 1
# #resource.minimum LOCAL = the lowest possible cost * 100
scoreboard players operation #resource.minimum LOCAL = #scaling RETURN
scoreboard players operation #resource.minimum LOCAL /= #10 CONST
execute if score #scaling RETURN matches 1.. if score #resource.minimum LOCAL matches ..99 run scoreboard players set #resource.minimum LOCAL 100

data modify storage constructor:this array set value []
data modify storage constructor:this array set from storage constructor:this stat.resource.scaling
execute store result score #scaling RETURN run function constructor:component/_scaling
execute if score #scaling RETURN < #resource.minimum LOCAL run return run scoreboard players get #resource.minimum LOCAL
return run scoreboard players get #scaling RETURN
