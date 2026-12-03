# scoreboard players get #status.recursion RETURN
execute store result storage constructor:this scaling.scaling int 1 run scoreboard players get #scaling RETURN
# execute store result score #get_stat RETURN run data get entity @s SelectedItem.components.minecraft:enchantments.enchantment_dimitra:ability_duration
scoreboard players reset #get_stat RETURN
scoreboard players operation #get_stat RETURN += @s status.dimitra.damage
return run scoreboard players get #get_stat RETURN
