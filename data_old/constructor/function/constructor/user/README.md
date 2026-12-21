`constructor/user` is used to calculate data of the player

It's called when a player
- switches item
- gains a level
- stats change (e.g. enchantment active)

All data is stored inside of scoreboard
this way `data\constructor\function\get_stat` only has the get the pre calculated score

Example:
The player has scores that like `ability_strength`. In the future there will be scoreboards `ability_strength.base`, `ability_strength.multiplicative`, `ability_strength.bonus` 
When a player switches an item it will calculate `(base * multiplicative) + bonus + other` (other can refer to unique stats e.g. a skill that makes swords deal +1 damage)

by calculating this once at weapon switch it doesn't have to calculate these stats each time a player uses an ability

Note: it only updates the stats that changed. For example if a sword has ability strength 20 it will only update this stat

All stats that will be calculated:
- ability_strength (e.g. `entity.dimitra.attribute.ability.strength`)
- ability_cooldown
- ability_duration
- ability_range
- ability_efficiency

Each will get a `base`, `multiplicative` and `bonus` score. The result will be saved in `entity.dimitra.attribute.ability.strength`

The reason I need to build this constructor is because in the current version `1.21.11` there is no way to add custom attributes to the game. This will simulate this

idea:
Inside of a storage (e.g. `config.ability:soul_bound`) add 2 fields: `UUID` and `stat`
- UUID will be the UUID from the last player that modified this storage
- stat is used to check if the stats from the user changed since the last time it was called

Each time this function is called, the scoreboard stat if this entity goes up by 1
