# empty array = no scaling, return the base value (otherwise the `scaling` of the previous component is used)
execute unless data storage constructor:this array[0] run return run scoreboard players get #scaling RETURN

# data remove storage constructor:this scaling
data modify storage constructor:this scaling set from storage constructor:this array[0]
# tellraw @a ["\n",{"storage":"constructor:this","nbt":"scaling"},"\n"]
# {"type": "total_attack_damage", "scaling": 100}
execute store result score #scaling LOCAL run function constructor:component/scaling_array
# if sort: "additive" = add value to RETURN || "multiplicative" use #scaling LOCAL as a % to increase #scaling PARSE || "multiplicative_total" use #scaling LOCAL as a % to increase #scaling RETURN
# tellraw @s [{"score":{"objective":"LOCAL","name":"#scaling"}}," scaling 1"]
# tellraw @s [{"score":{"objective":"RETURN","name":"#scaling"}}," scaling return"]

function constructor:component/_sort
# tellraw @s [{"score":{"objective":"RETURN","name":"#scaling"}}," scaling return"]

data remove storage constructor:this array[0]
execute if data storage constructor:this array[0] run return run function constructor:component/_scaling
# return when array is empty
return run scoreboard players get #scaling RETURN