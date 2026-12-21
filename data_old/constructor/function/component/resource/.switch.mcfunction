# runs the file of the resource, based on stat.resource.sort
# every file returns 1 if it is paid, and fails if the player does not have enough
execute if data storage constructor:this stat.resource{sort:"mana"} run return run function constructor:component/resource/mana
execute if data storage constructor:this stat.resource{sort:"energy"} run return run function constructor:component/resource/energy
execute if data storage constructor:this stat.resource{sort:"accumulated_souls"} run return run function constructor:component/resource/accumulated_souls

# unknown sort = free
execute if data storage config:debug {debug:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"text":"unknown resource sort: "},{"storage":"constructor:this","nbt":"stat.resource.sort"}]
return 1
