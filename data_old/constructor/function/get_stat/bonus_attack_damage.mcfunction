execute store result score #get_stat RETURN run attribute @s minecraft:attack_damage get 1
execute store result score #get_stat LOCAL run attribute @s minecraft:attack_damage base get 1
scoreboard players operation #get_stat RETURN -= #get_stat LOCAL
return run scoreboard players get #get_stat RETURN
