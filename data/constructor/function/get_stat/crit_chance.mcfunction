# execute store result score #0 LOCAL run data get storage constructor:this enchantments."enchantment_dimitra:crit_chance"
# scoreboard players operation #get_stat RETURN = #0 LOCAL
scoreboard players operation #get_stat RETURN += @s entity.dimitra.attribute.crit_chance
# execute store result score @s entity.dimitra.attribute.crit_chance 
scoreboard players operation #get_stat RETURN /= #1000 CONST
return run scoreboard players get #get_stat RETURN
