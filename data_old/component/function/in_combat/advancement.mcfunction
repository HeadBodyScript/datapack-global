advancement revoke @s only component:in_combat/entity_hurt_player
advancement revoke @s only component:in_combat/player_hurt_entity
advancement revoke @s only component:in_combat/player_killed_entity
scoreboard players set @s player.dimitra.in_combat 260
# execute if data storage config:debug {debug:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"admin.debug.selector","with":[{"selector":"@s"}]},"In Combat TRUE"]