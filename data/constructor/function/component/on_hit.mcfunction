# returns the amount of on-hit stacks * 100
# on hit only checks for sources that give extra stacks and adds them to the default value
execute store result score #scaling RETURN run data get storage constructor:this stat.on_hit.value 1000
function constructor:component/_round

# fixed = only use the default value
execute if data storage constructor:this stat.on_hit{fixed:1b} run return run scoreboard players get #scaling RETURN

execute if entity @s[advancements={arcane_dimitra:passive/phantom/default=true}] run scoreboard players operation #scaling RETURN += #100 CONST

execute if data storage config:debug {debug:1b,calculation:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"misc.dimitra.on_hit","with":[{"score":{"objective":"RETURN","name":"#scaling"}}]}," * 100"]
return run scoreboard players get #scaling RETURN
