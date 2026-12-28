# shared by every constructor, run constructor:constructor/_setup first
# every component returns its result * 100, `float 0.01` turns it back into the real value

# the order is important:
# recursion and on_hit can be used as a scaling type in damage || crit uses the result of damage
execute if data storage constructor:this stat.recursion{bool:1b} store result storage constructor:this stat.recursion.modified_value float 0.01 run function constructor:component/recursion
execute if data storage constructor:this stat.on_hit{bool:1b} store result storage constructor:this stat.on_hit.modified_value float 0.01 run function constructor:component/on_hit
execute if data storage constructor:this stat.damage{bool:1b} store result storage constructor:this stat.damage.modified_value float 0.01 run function constructor:component/damage
execute if data storage constructor:this stat.crit{bool:1b} store result storage constructor:this stat.crit.modified_value float 0.01 run function constructor:component/crit

# cooldown and duration: `value` is in seconds, `modified_value` is in ticks
execute if data storage constructor:this stat.cooldown{bool:1b} store result storage constructor:this stat.cooldown.modified_value float 0.01 run function constructor:component/cooldown
execute if data storage constructor:this stat.duration{bool:1b} store result storage constructor:this stat.duration.modified_value float 0.01 run function constructor:component/duration
execute if data storage constructor:this stat.range{bool:1b} store result storage constructor:this stat.range.modified_value float 0.01 run function constructor:component/range
execute if data storage config:debug {debug:1b} run tellraw @s [{"translate":"admin.debug.prefix"},{"translate":"misc.dimitra.recursion",with:[{"storage":"constructor:this","nbt":"stat.recursion.modified_value"}]},"     ",{"translate":"misc.dimitra.on_hit",with:[{"storage":"constructor:this","nbt":"stat.on_hit.modified_value"}]},"     ",{"translate":"misc.dimitra.damage",with:[{"storage":"constructor:this","nbt":"stat.damage.modified_value"}]},"     ",{"translate":"misc.dimitra.crit_damage",with:[{"storage":"constructor:this","nbt":"stat.crit.modified_value"}]},"     ",{"translate":"misc.dimitra.cooldown",with:[{"storage":"constructor:this","nbt":"stat.cooldown.modified_value"}]},"     ",{"translate":"misc.dimitra.duration",with:[{"storage":"constructor:this","nbt":"stat.duration.modified_value"}]},"     ",{"translate":"misc.dimitra.range",with:[{"storage":"constructor:this","nbt":"stat.range.modified_value"}]}]
