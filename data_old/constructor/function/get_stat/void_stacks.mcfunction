# the stacks are saved on the victim, but the constructor is executed as the attacker
# void_consumption/enchantment/default already puts the stacks of the victim in stat.damage.value, so this returns 0 to not count them twice
return 0
