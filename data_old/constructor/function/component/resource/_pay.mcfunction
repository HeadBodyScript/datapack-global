# removes #constructor.resource LOCAL from the player
# returns 1 if it is paid (or free), fails if the player does not have enough. Nothing is removed if it fails

# "spend": false = only calculate the cost. Used by abilities that give mana (gather)
execute if data storage constructor:this stat.resource{spend:false} run return 1

# a stat can only be paid once, so an ability without a config can not pay for the previous ability again
data modify storage constructor:this stat.resource.spend set value false

# mobs and bosses do not need mana
execute unless entity @s[type=minecraft:player] run return 1

return run function constructor:component/resource/.switch
