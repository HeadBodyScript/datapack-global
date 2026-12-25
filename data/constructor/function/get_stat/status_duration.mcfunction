scoreboard players set #get_stat RETURN 0
scoreboard players operation #get_stat RETURN += @s status.dimitra.attribute.duration
return run scoreboard players get #get_stat RETURN
