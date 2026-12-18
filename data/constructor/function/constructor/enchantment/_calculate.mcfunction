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
