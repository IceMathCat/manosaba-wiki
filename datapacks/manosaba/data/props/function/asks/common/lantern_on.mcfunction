advancement revoke @s only props:lantern_on
execute if items entity @s weapon.mainhand minecraft:redstone[minecraft:item_model="minecraft:soul_lantern"] run return run function props:regive/common/lantern/on/lantern_mainhand
execute if items entity @s weapon.offhand minecraft:redstone[minecraft:item_model="minecraft:soul_lantern"] run return run function props:regive/common/lantern/on/lantern_offhand
