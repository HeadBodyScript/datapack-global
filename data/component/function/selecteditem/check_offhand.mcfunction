execute if data storage config:debug {debug:1b} run tellraw @a [{"translate":"admin.debug.prefix"},{"translate":"admin.debug.selector","with":[{"selector":"@s"}]},"Switched Offhand"]
# check if weapon (offhand)
execute unless items entity @s weapon.offhand #global:weapon run return fail
function component:selecteditem/success