# execute store result score #get_stat RETURN run scoreboard players get #TEMP.arcane.dimitra.counter.applied_void INT
# return run scoreboard players get #get_stat RETURN



# execute store result score #LOCAL RETURN run data get storage constructor:this stat.on_hit.modified_value 1
# execute as @s[advancements={arcane_dimitra:passive/phantom/default=true}] run scoreboard players add #LOCAL RETURN 1
# return run scoreboard players get #LOCAL RETURN

# legacy code