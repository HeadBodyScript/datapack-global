# $summon text_display ~ ~2 ~ {text:[{"text":"$(damage)","color":"red"}],background:-16777216,shadow:0b,Tags:["ADMINTEST"]}
# $scoreboard players set #TEMP LOCAL $(damage)
# say default
# tellraw @a [{"storage":"constructor:this","nbt":"by_uuid"}]
# execute if data storage config:debug {debug:1b,middleware:1b} run tellraw @a [{translate:admin.debug.middleware.damage,with:[{"storage":"constructor:this","nbt":"by_uuid.UUID"},{"storage":"constructor:this","nbt":"by_uuid.value"},{"storage":"constructor:this","nbt":"by_uuid.type"}]}]
$execute if data storage config:debug {debug:1b,middleware:1b} run tellraw @a [{"translate":"admin.debug.prefix"},{"translate":"admin.debug.selector","with":[{"selector":"@s"}]},"$(value) $(damage_type)/$(damage_sort) by ",{"translate":"admin.debug.selector","with":[{"selector":"@n[scores={player.global.uuid=$(UUID)}]"}]}]
$execute run damage @s $(value) global:$(damage_type)/$(damage_sort) by @n[scores={player.global.uuid=$(UUID)}]

