#传入参数$(distance) $(x1) $(y1) $(z1) $(x2) $(y2) $(z2) 
$scoreboard players set @s general_compute $(x1)
$scoreboard players remove @s general_compute $(x2)
$execute unless score @s general_compute matches -$(distance)..$(distance) run return 0

$scoreboard players set @s general_compute $(y1)
$scoreboard players remove @s general_compute $(y2)
$execute unless score @s general_compute matches -$(distance)..$(distance) run return 0

$scoreboard players set @s general_compute $(z1)
$scoreboard players remove @s general_compute $(z2)
$execute unless score @s general_compute matches -$(distance)..$(distance) run return 0

return 1
