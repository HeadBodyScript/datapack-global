execute store result score #get_stat RETURN run attribute @s minecraft:max_health get
execute store result score #get_stat LOCAL run attribute @s minecraft:max_health base get
scoreboard players operation #get_stat RETURN -= #get_stat LOCAL
return run scoreboard players get #get_stat RETURN
