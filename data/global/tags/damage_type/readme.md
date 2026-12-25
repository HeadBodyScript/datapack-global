Only includes `global:` not `minecraft:`
Every damage type is a folder: `global:<type>/default`, `global:<type>/crit` and `global:<type>/on_hit`
Include all 3 in `is_<type>`. `sort/is_normal` = every `*/default`, `sort/is_crit` = every `*/crit`, `sort/is_on_hit` = every `*/on_hit`
the default `minecraft:` includes `#global:*` to include all damage types from global
