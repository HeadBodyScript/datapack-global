# used by status effects, needs to be executed as the attacker
function constructor:constructor/enchantment/_setup

# +20% damage
execute as @s[advancements={status_effect_dimitra:double_damage=true}] store result storage constructor:this stat.damage.value float 0.01 run data get storage constructor:this stat.damage.value 120

function constructor:constructor/enchantment/_calculate

# whole numbers for the status effects, 0 if the component is not used
execute store result score #status.recursion RETURN run data get storage constructor:this stat.recursion.modified_value
execute store result score #status.duration RETURN run data get storage constructor:this stat.duration.modified_value
return 1
