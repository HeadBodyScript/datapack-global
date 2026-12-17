# why separate file? For skill refund mana
execute unless score @s entity.dimitra.energy >= #constructor.resource LOCAL run return run function constructor:component/resource/_not_enough
execute if data storage config:debug {debug:1b,combat_log:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"misc.dimitra.resource",with:[{"score":{"objective":"LOCAL","name":"#constructor.resource"}}]}]
scoreboard players operation @s entity.dimitra.energy -= #constructor.resource LOCAL
return 1
