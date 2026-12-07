advancement revoke @s only props:lantern_off
execute if items entity @s weapon.mainhand minecraft:lantern run return run function props:regive/common/lantern/off/lantern_mainhand
execute if items entity @s weapon.offhand minecraft:lantern run return run function props:regive/common/lantern/off/lantern_offhand
