$damage @s $(value) global:$(damage_type)/$(damage_sort) by @n[scores={player.global.uuid=$(UUID)}]
execute if data storage config:debug {debug:1b,middleware:1b} run tellraw @a "Callback"
data remove storage constructor:this queue
# check if storage is still a list