scoreboard players set #get_stat RETURN 0
scoreboard players operation #get_stat RETURN += @s entity.dimitra.attribute.range_damage
return run scoreboard players get #get_stat RETURN
