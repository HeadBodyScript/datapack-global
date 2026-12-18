# shared by every constructor, run this first
# clears everything that could be left over from the previous constructor

# damage list
data modify storage constructor:this macro set value []

execute store result storage constructor:this UUID int 1 store result storage constructor:this stat.macro.UUID int 1 run scoreboard players get @s player.global.uuid

# read the enchantments 1 time, get_stat/* uses this copy (reading the nbt of a player is slow)
data modify storage constructor:this enchantments set value {}
data modify storage constructor:this enchantments set from entity @s SelectedItem.components."minecraft:enchantments"
