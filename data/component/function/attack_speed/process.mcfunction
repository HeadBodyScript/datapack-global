scoreboard players add @s player.global.attack_speed 20
execute unless score @s player.global.attack_speed matches 420.. run return fail
scoreboard players reset @s player.global.attack_speed
scoreboard players reset @s player.global.attack_speed.amount
