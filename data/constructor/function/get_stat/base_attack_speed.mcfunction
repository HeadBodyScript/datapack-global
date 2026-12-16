# * 40, same as get_stat/attack_speed
execute store result score #get_stat RETURN run attribute @s minecraft:attack_speed base get 40
return run scoreboard players get #get_stat RETURN
