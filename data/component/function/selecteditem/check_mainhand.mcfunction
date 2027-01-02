execute if data storage config:debug {debug:1b} run tellraw @a [{"translate":"admin.debug.prefix"},{"translate":"admin.debug.selector","with":[{"selector":"@s"}]},"Switched Mainhand"]
# check if weapon (mainhand)
execute unless items entity @s weapon.mainhand #global:weapon run return fail
function component:selecteditem/success