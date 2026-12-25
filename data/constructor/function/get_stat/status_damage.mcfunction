# use this with "sort": "multiplicative", status_damage is a % that increases the damage
scoreboard players set #get_stat RETURN 0
scoreboard players operation #get_stat RETURN += @s status.dimitra.attribute.damage
return run scoreboard players get #get_stat RETURN
