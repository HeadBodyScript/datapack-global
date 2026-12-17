# builds the list `constructor:this macro` from the scores of the nearest projectile, use component:macro_damage/middleware/by_uuid after this
# {tag: "projectile.dimitra.ember", config: "config.ability:ember"}
# requires: owner.global.uuid, projectile.global.damage, projectile.global.crit on the projectile
# damage, crit and range are saved * 1000 on the projectile, so decimals are not lost (1.5 = 1500)

# always reset, so nothing is dealt if the projectile doesn't exist anymore
data modify storage constructor:this macro set value []
$execute unless entity @n[tag=$(tag)] run return fail

# damage
data modify storage constructor:this macro append from storage config.constructor:template macro
$data modify storage constructor:this macro[-1].type set from storage $(config) stat.damage.type
$execute store result storage constructor:this macro[-1].UUID int 1 run scoreboard players get @n[tag=$(tag)] owner.global.uuid
$execute store result storage constructor:this macro[-1].value float 0.001 run scoreboard players get @n[tag=$(tag)] projectile.global.damage

# crit
$execute unless score @n[tag=$(tag)] projectile.global.crit matches 1.. run return 1
data modify storage constructor:this macro append from storage config.constructor:template macro
$data modify storage constructor:this macro[-1].type set from storage $(config) stat.crit.type
$execute store result storage constructor:this macro[-1].UUID int 1 run scoreboard players get @n[tag=$(tag)] owner.global.uuid
$execute store result storage constructor:this macro[-1].value float 0.001 run scoreboard players get @n[tag=$(tag)] projectile.global.crit
return 1
