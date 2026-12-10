# make a get stat that has everything
execute store result score #calculate.value PARSE run function constructor:get_stat/_switch
execute if data storage config:debug {debug:1b,combat_log:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"score":{"objective":"PARSE","name":"#calculate.value"}}," Damage Type"]
execute store result score #calculate.percent PARSE run data get storage constructor:this scaling.scaling
execute if data storage config:debug {debug:1b,combat_log:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"score":{"objective":"PARSE","name":"#calculate.percent"}}," Scaling"]
return run function component:calculate/percentage_of

# execute if data storage config:debug {debug:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"admin.debug.selector","with":[{"selector":"@s"}]},"Modified ",{"translate":"misc.dimitra.damage","with":[{"score":{"objective":"RETURN","name":"#0"}}],"hover_event":{"action":"show_text","value":{"translate":"misc.dimitra.damage.description"}}}]
# return run scoreboard players get #0 RETURN



# return value if scaling is 100%


# object = {"type": "accumulated_souls", "scaling": 10}

