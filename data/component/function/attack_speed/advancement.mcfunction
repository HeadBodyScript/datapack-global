advancement revoke @s only component:attack_speed
execute store result score @s player.global.attack_speed run attribute @s minecraft:attack_speed get 100
scoreboard players add @s player.global.attack_speed.amount 1
