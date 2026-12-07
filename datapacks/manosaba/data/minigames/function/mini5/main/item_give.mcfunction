execute unless score @s g5checkEnderPearl matches ..-1 store result score @s g5checkEnderPearl run clear @s ender_pearl 0
execute if score @s g5checkEnderPearl matches ..0 run scoreboard players remove @s g5checkEnderPearl 1
execute if score @s g5checkEnderPearl matches ..-100 run item replace entity @s hotbar.1 with ender_pearl 1
execute if score @s g5checkEnderPearl matches ..-100 run scoreboard players set @s g5checkEnderPearl 1

item replace entity @s hotbar.0 with minecraft:end_crystal[enchantments={knockback:1},can_place_on=[{blocks:obsidian}]] 64