
# if sort: 
# "additive" = add value to RETURN
# "multiplicative" use #scaling LOCAL as a % to increase #scaling PARSE
# "multiplicative_total" use #scaling LOCAL as a % to increase #scaling RETURN
# "multiplicative_" use #scaling LOCAL as a % to decrease #scaling PARSE

execute if data storage constructor:this scaling{"sort":"multiplicative"} store result score #scaling RETURN run return run function constructor:component/sort/multiplicative
# execute if data storage constructor:this scaling{"sort":"multiplicative_total"} store result score #scaling RETURN run return run function constructor:component/sort/multiplicative
execute if data storage constructor:this scaling{"sort":"percentage_of"} store result score #scaling RETURN run return run function constructor:component/sort/percentage_of

# default additive
# say additive
scoreboard players operation #scaling RETURN += #scaling LOCAL
