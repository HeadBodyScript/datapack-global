scoreboard players reset #get_stat RETURN
execute store result score #0 LOCAL run data get storage constructor:this enchantments."enchantment_dimitra:status_chance"
scoreboard players operation #get_stat RETURN += #0 LOCAL
scoreboard players operation #get_stat RETURN += @s entity.dimitra.attribute.status_chance
return run scoreboard players get #get_stat RETURN
