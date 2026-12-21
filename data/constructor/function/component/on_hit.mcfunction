# returns the amount of on-hit stacks * 100
# on hit only checks for sources that give extra stacks and adds them to the default value (phantom = +1)
# "fixed": true = only use the default value
execute store result score #scaling RETURN run compute default float constructor:component/on_hit

execute unless data storage constructor:this stat.on_hit{fixed:1b} if data storage config:debug {debug:1b,calculation:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"misc.dimitra.on_hit","with":[{"score":{"objective":"RETURN","name":"#scaling"}}]}," * 100"]
return run scoreboard players get #scaling RETURN
