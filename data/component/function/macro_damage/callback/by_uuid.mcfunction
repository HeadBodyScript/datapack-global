$damage @s $(damage) global:$(damage_type) by @n[scores={player.global.uuid=$(UUID)}]
execute if data storage config:debug {debug:1b,middleware:1b} run tellraw @a "Callback"
data remove storage constructor:this by_uuid[]
# check if storage is still a list