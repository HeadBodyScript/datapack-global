execute store result score @s player.global.selected_item.uuid run data get entity @s SelectedItem.components.minecraft:custom_data."uuid"
execute store result score @s player.global.offhand.uuid run data get entity @s equipment.offhand.components.minecraft:custom_data."uuid"
execute store result score @s player.global.selected_item_slot run data get entity @s SelectedItemSlot
execute unless score @s player.global.selected_item.uuid = @s player.global.selected_item.uuid.old run return run function component:selecteditem/check_mainhand
execute unless score @s player.global.selected_item_slot = @s player.global.selected_item_slot.old run return run function component:selecteditem/check_mainhand
execute unless score @s player.global.offhand.uuid = @s player.global.offhand.uuid.old run return run function component:selecteditem/check_offhand