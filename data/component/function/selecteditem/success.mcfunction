data remove storage constructor:selecteditem SelectedItem
data remove storage constructor:selecteditem equipment
data modify storage constructor:selecteditem SelectedItem set from entity @s SelectedItem
data modify storage constructor:selecteditem equipment set from entity @s equipment

# data remove storage constructor:selecteditem enchantments
# data modify storage constructor:selecteditem enchantments set from entity @s SelectedItem.components."minecraft:enchantments"

# mainhand
# offhand
# armor

### example `SelectedItem.components.minecraft:custom_data`
#   "dimitra:attribute_modifiers": {
#       "crit_chance": {
#           "base": 2.5,
#           "add_multiplied_base": 0.0,
#           "add_multiplied_total": 0.0,
#           "add_value": 0.0
#       },
#       "crit_damge": {
#           "base": 3.0,
#           "add_multiplied_base": 0.0,
#           "add_multiplied_total": 0.0,
#           "add_value": 0.0
#       }
#   }

# item cooldown
execute if data entity @s SelectedItem.components."minecraft:use_cooldown"{"cooldown_group":"dimitra:recharge_speed"} run function dimitra:misc/test

execute store result score @s arcane.dimitra.counter.runic_blade run data get storage constructor:selecteditem stat.stat.runic_blade 1
execute store result score @s arcane.dimitra.counter.striking_dash run data get storage constructor:selecteditem stat.stat.striking_dash 1




# make a unique check for off hand 
# player attributes (scoreboard), stats (item), advancements (skills) (item specific e.g. swords gain +12 crit chance)

# get stats from storage `constructor:selecteditem stat."dimitra:attribute_modifiers"`
data modify storage constructor:attribute this set from storage config:attribute this


# data modify storage constructor:attribute this.attribute_modifiers set from storage constructor:selecteditem stat."dimitra:attribute_modifiers"

# get stats based on item_type (e.g. axe, battle_axe, dagger, sword) identified by `"forge_dimitra:type": "sword"` example: `"minecraft:custom_data": {"forge_dimitra:type": "sword","resource": "copper"}`
# if no `forge_dimitra:type` is found, default to vanilla item type
# this will call a unique file per type where advancements (skills) are read and applied
function #attribute_dimitra:get_attribute_modifiers
function #attribute_dimitra:calculate


# "crit_chance": {"base": 2.5,"add_multiplied_base": 0.0,"add_multiplied_total": 0.0,"add_value": 0.0}