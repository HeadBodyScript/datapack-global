@data = `constructor:this stat`

This folder is responsible for the math and output of data

All the features and rules will be explained in this file


# file tree
📦constructor
 ┣ 📂context_float_provider // ALL the math of the components, the functions only collect the data
 ┃ ┣ 📂component // 1 provider per component, returns the result * 100 (except chance, crit/once: how many times)
 ┃ ┃ ┣ 📂crit
 ┃ ┃ ┃ ┣ 📜chance.json // crit_chance with override "scaling"
 ┃ ┃ ┃ ┣ 📜damage.json // crit_damage with override "scaling"
 ┃ ┃ ┃ ┗ 📜once.json // traditional crit, max 1 time
 ┃ ┃ ┣ 📜chance.json // how many times calc.chance (in %) passed: 250% = 2, and 50% chance for another 1
 ┃ ┃ ┣ 📜cooldown.json
 ┃ ┃ ┣ 📜crit.json
 ┃ ┃ ┣ 📜damage.json
 ┃ ┃ ┣ 📜duration.json
 ┃ ┃ ┣ 📜on_hit.json
 ┃ ┃ ┣ 📜range.json
 ┃ ┃ ┣ 📜recursion.json
 ┃ ┃ ┗ 📜resource.json
 ┃ ┗ 📂scaling // applies the `scaling` list (calc.scaling) to the default value (calc.base * calc.multiplier)
 ┃   ┣ 📂amount // N.json = stat * scaling of object N
 ┃   ┣ 📂step // N.json = the value after object N, uses the sort of object N. step/1 starts at base
 ┃   ┣ 📜base.json
 ┃   ┣ 📜result.json // the value after the last step, never negative
 ┃   ┗ 📜sum.json // every amount added together, sort is ignored (recursion)
 ┣ 📂function
 ┃ ┣ 📂component // called in the constructor. Grouped into their own type to allow unique features per type. 
 ┃ ┃ ┣ 📂crit
 ┃ ┃ ┃ ┣ 📜chance.mcfunction // sets calc.chance
 ┃ ┃ ┃ ┣ 📜count.mcfunction
 ┃ ┃ ┃ ┗ 📜damage.mcfunction // sets calc.crit_damage
 ┃ ┃ ┣ 📂resource
 ┃ ┃ ┃ ┣ 📜.switch.mcfunction
 ┃ ┃ ┃ ┣ 📜accumulated_souls.mcfunction
 ┃ ┃ ┃ ┣ 📜energy.mcfunction
 ┃ ┃ ┃ ┣ 📜mana.mcfunction
 ┃ ┃ ┃ ┣ 📜_not_enough.mcfunction
 ┃ ┃ ┃ ┗ 📜_pay.mcfunction // removes the cost from the player, fails if the player does not have enough
 ┃ ┃ ┣ 📜cooldown.mcfunction
 ┃ ┃ ┣ 📜crit.mcfunction
 ┃ ┃ ┣ 📜damage.mcfunction
 ┃ ┃ ┣ 📜duration.mcfunction
 ┃ ┃ ┣ 📜on_hit.mcfunction
 ┃ ┃ ┣ 📜range.mcfunction
 ┃ ┃ ┣ 📜recursion.mcfunction
 ┃ ┃ ┣ 📜resource.mcfunction
 ┃ ┃ ┣ 📜stack.mcfunction
 ┃ ┃ ┣ 📜status.mcfunction
 ┃ ┃ ┣ 📜_scaling.mcfunction // loops through `scaling`, adds the stat of the player and the sort as a number to calc.scaling
 ┃ ┃ ┗ 📜_sort.mcfunction // the sort as a number, a provider can not read a string
 ┃ ┣ 📂constructor // the constructor. Here the @data will be dissected. Each component has a return value that is stored as `stat.{type}.modified_value` and should be saved as a `float`
 ┃ ┃ ┣ 📜basic.mcfunction
 ┃ ┃ ┣ 📜default.mcfunction
 ┃ ┃ ┣ 📜on_hit.mcfunction
 ┃ ┃ ┣ 📜status.mcfunction
 ┃ ┃ ┣ 📜_calculate.mcfunction // runs every component, shared by all constructors
 ┃ ┃ ┗ 📜_setup.mcfunction // clears the data of the previous constructor, shared by all constructors
 ┃ ┣ 📂get_stat // is a library of stats that the constructor can use to obtain an `int` value used in the calculation
 ┃ ┃ ┣ 📂resource
 ┃ ┃ ┃ ┣ 📜.switch
 ┃ ┃ ┃ ┣ 📜energy.mcfunction
 ┃ ┃ ┃ ┗ 📜mana.mcfunction
 ┃ ┃ ┣ 📂type
 ┃ ┃ ┃ ┣ 📜cooldown.mcfunction
 ┃ ┃ ┃ ┣ 📜crit_chance.mcfunction
 ┃ ┃ ┃ ┣ 📜damage.mcfunction
 ┃ ┃ ┃ ┣ 📜duration.mcfunction
 ┃ ┃ ┃ ┣ 📜range.mcfunction
 ┃ ┃ ┃ ┣ 📜recursion.mcfunction
 ┃ ┃ ┃ ┣ 📜resource.mcfunction
 ┃ ┃ ┃ ┗ 📜resource.type.mcfunction
 ┃ ┃ ┣ 📜ability_cooldown.mcfunction
 ┃ ┃ ┣ 📜ability_duration.mcfunction
 ┃ ┃ ┣ 📜ability_efficiency.mcfunction
 ┃ ┃ ┣ 📜ability_range.mcfunction
 ┃ ┃ ┣ 📜ability_strength.mcfunction
 ┃ ┃ ┣ 📜accumulated_souls.mcfunction
 ┃ ┃ ┣ 📜attack_speed.mcfunction
 ┃ ┃ ┣ 📜base_armor.mcfunction
 ┃ ┃ ┣ 📜base_attack_damage.mcfunction
 ┃ ┃ ┣ 📜base_attack_speed.mcfunction
 ┃ ┃ ┣ 📜base_health.mcfunction
 ┃ ┃ ┣ 📜bonus_attack_damage.mcfunction
 ┃ ┃ ┣ 📜bonus_health.mcfunction
 ┃ ┃ ┣ 📜crit_chance.mcfunction
 ┃ ┃ ┣ 📜crit_damage.mcfunction
 ┃ ┃ ┣ 📜on_hit.mcfunction
 ┃ ┃ ┣ 📜ranged_damage.mcfunction
 ┃ ┃ ┣ 📜status_chance.mcfunction
 ┃ ┃ ┣ 📜status_damage.mcfunction
 ┃ ┃ ┣ 📜status_duration.mcfunction
 ┃ ┃ ┣ 📜total_armor.mcfunction
 ┃ ┃ ┣ 📜total_attack_damage.mcfunction
 ┃ ┃ ┣ 📜total_health.mcfunction
 ┃ ┃ ┣ 📜void_stacks.mcfunction
 ┃ ┃ ┗ 📜_switch.mcfunction
 ┃ ┣ 📂tags
 ┃ ┃ ┣ 📂ability
 ┃ ┃ ┃ ┣ 📜active.mcfunction
 ┃ ┃ ┃ ┣ 📜attack.mcfunction
 ┃ ┃ ┃ ┣ 📜charge.mcfunction
 ┃ ┃ ┃ ┣ 📜on_hit.mcfunction
 ┃ ┃ ┃ ┗ 📜passive.mcfunction
 ┃ ┃ ┣ 📜get_type.ability.mcfunction
 ┃ ┃ ┣ 📜get_type.weapon.post.mcfunction
 ┃ ┃ ┗ 📜get_type.weapon.pre.mcfunction
 ┃ ┣ 📂_initialize
 ┃ ┃ ┣ 📜scoreboard.mcfunction
 ┃ ┃ ┗ 📜storage.mcfunction
 ┃ ┣ 📂_process
 ┃ ┃ ┗ 📜default.mcfunction
 ┃ ┣ 📜initialize.mcfunction
 ┃ ┗ 📜process.mcfunction
 ┗ 📜README.md


These are the data values
data modify storage config.constructor:template macro set value {"value": 0.0, "damage_type": "player_attack", "damage_sort": "default", "UUID": 0 }
data modify storage constructor:this macro set value []
data modify storage config.constructor:template stat set value {\
	"damage":         {"bool": false, "value": 0.0, "damage_type": "player_attack", "damage_sort": "default", "scaling": []},\
	"crit":           {"bool": false, "value": 0.0, \
        "crit_chance": {"value": 0.0, "override": "score", "scaling": [{"type": "crit_chance", "scaling": 1.0}]}, \
        "crit_damage": {"value": 0.0, "override": "score", "scaling": [{"type": "crit_damage", "scaling": 1.0}]}},\
	"on_hit":      	  {"bool": false, "value": 0.0, "fixed": false},\
	"recursion":      {"bool": false, "value": 0.0, "scaling": [{"type": "status_chance", "scaling": 1.0, "sort": "additive"}]},\
	"cooldown":       {"bool": false, "value": 0.0, "scaling": [{"type": "ability_cooldown", "scaling": 1.0, "sort": "haste"}]},\
	"duration":       {"bool": false, "value": 0.0, "scaling": [{"type": "ability_duration", "scaling": 1.0, "sort": "multiplicative"}]},\
	"range":          {"bool": false, "value": 0.0, "scaling": [{"type": "ability_range", "scaling": 1.0, "sort": "multiplicative"}]},\
	"resource":       {"bool": false, "value": 0.0, "scaling": [{"type": "ability_efficiency", "scaling": 1.0, "sort": "multiplicative_inverse"}], "sort": "mana"},\
	"tags":           []\
}

`config.constructor:template macro` is used as an object that gets added to `constructor:this macro` as a list
`constructor:this macro` is a list that is looped through inside of the `macro_damage/middleware` functions
`config.constructor:template stat` is what is copied into `constructor:this stat` where the constructor will used the data to return a value that is stored as `stat.{type}.modified_value` and should be saved as a `float`

I will now explain how `config.constructor:template stat` is constructed
We have the main values `damage`, `crit`, `on_hit`, `recursion`, `cooldown`, `duration`, `range`, `resource`, `tags`
Inside each of these (except `tags`) there is a `"bool": true/false`. true = the constructor will calculate this component. false = this component is ignore. This is used to avoid calculating things that don't need to be calculated and reduces stress on the system
Next there is `"value": 0.0` this is the default value of this stat
Inside of `damage` there is a string called `"damage_type": "player_attack"`, this is the damage type that will be applied to the target, and `"damage_sort": "default"` (`default`, `crit` or `on_hit`). The damage dealt is `global:<damage_type>/<damage_sort>` (see `global/damage_type/<damage_type>/<damage_sort>.json`)
`crit` has no damage type of its own: the crit is added to the damage object (see technical details)
`"scaling": []` is a list where each item has a `type`, `scaling` and `sort`. The `type` refers to the stat that will be used in the calculation. `scaling` is a float that describes how effective the value from `type` is. `sort` is used to identify if the value from `"scaling": []` should be added `+` (additive), subtracted `-` (subtractive), multiplied `*` (multiplicative), devided `/` (multiplicative_inverse), percentage of `%` (percentage_of), haste `` by/from the main value
example:
> "damage":         {"bool": false, "value": 2.0, "damage_type": "player_attack", "damage_sort": "default", "scaling": [{"type": "attack_damage", "scaling": 0.5, "sort": "additive"}]}
> The player has 10 "attack_damage"
> (10 * 0.5) + 2 = 7
if no sort is provided, default to `additive` even if it doesn't make sense

in `"damage"` it should default to `additive`
in `"recursion"` it should add all values from `"scaling": []` together and that value will be used to loop through a function. the value is a % and if checks if the % passed out of 100 (value/100) if it passed add +1 to default value and remove 100 from scaling value. This loops untill the scaling value is 0 or less (This could be a check with a loot_table if that exploit still exists)
in `"cooldown"` (haste) the scaling should remove the scaling/value from the default value based on the haste formula. If the player has 50 haste stat on an ability that has a 60 second cooldown the ability should last 40 seconds (see formula. This should also work in reverse where if the player has -50 haste the cooldown should increase)
in `"duration"` (multiplicative) the scaling should increase the default value with a % from scaling/value. If the player has 50 duration stat on an ability that lasts 60 seconds the new duration should be 90 seconds (50% added to 60)
in `"range"` (multiplicative) it should work the same as with duration
in `"resource"` (multiplicative_inverse) it should be the reverse of duration. If the player has 50 efficiency stat on an ability that has 100 mana the new value should be 50 (50% of 100)
Haste:
{seconds} * 100 / (100 + {haste})
60 * 100 / (100 + 50) = 40

If the haste is negative the formula is used in reverse: {seconds} * (100 + {-haste}) / 100
60 * (100 + 50) / 100 = 90 (the normal formula would divide by 0 at -100 haste)

# technical details
- `cooldown` and `duration`: `value` is in seconds, `modified_value` is in ticks (60 seconds = 1200.0)
- `scaling` is applied from first to last, every sort changes the result of the previous one. `[additive 50, multiplicative 50]` on 10 = (10 + 50) + 50% = 90
- results are never negative. `multiplicative` can remove 90% at most
- results have 2 decimals, the rest is cut off (26.666 = 26.66). The math in between uses decimals, a % is not rounded to a whole %
- `scaling` can have at most 5 objects, the rest is ignored (debug shows a message). To allow more: add `amount/6.json` and `step/6.json` (copy 5 and change the index and the step it uses) and let `result.json` and `sum.json` use 6
- the math is done by the providers in `context_float_provider`, with `compute default float <provider>`. A provider can not run get_stat or read a string, so `component/_scaling` adds the stat of the player (`stat`) and the sort as a number (`sort_id`) to every object of `calc.scaling` first
- `recursion` adds everything in `scaling` together and ignores `sort`
- `on_hit`: `value` is the amount of stacks, other sources (phantom) add to it. `"fixed": true` only uses `value`
- `crit`: `modified_value` is the bonus damage. The `crit_chance` and `crit_damage` `value` are in % (50.0 = 50%)
  - the crit does not add a new object to `constructor:this macro`. Its bonus damage is added to the `value` of the damage object (`macro[-1]`) and that object gets `"damage_sort": "crit"`, so the whole hit is dealt as `global:<damage_type>/crit`. No crit = the object keeps its own `damage_sort`
  - `macro/from_projectile` does the same with the scores of the projectile
- `resource`: the default constructor calculates the cost and removes it from the player. Do not remove it again in the ability
  - if the player does not have enough, the constructor fails (`global:success success` = 0b), nothing is removed and nothing else is calculated
  - efficiency can remove 90% at most, and an ability with a cost always costs at least 1. The player pays a whole number (7.5 = 7)
  - `"sort"` is what the player pays with: `mana`, `energy` or `accumulated_souls`
  - `"spend": false` only calculates the cost (gather uses this, it gives mana)
  - mobs and bosses do not pay
- projectiles and status effects save `damage`, `crit` and `range` * 1000 in their scoreboard, so decimals are not lost. Read them with `float 0.001`

# tests
`/function _testing:test_scripts/constructor` tests every rule in this file
`/function _testing:test_scripts/constructor_live_damage` tests if the damage is dealt to an entity
