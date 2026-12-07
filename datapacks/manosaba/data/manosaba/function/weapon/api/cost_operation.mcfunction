##接收参数 $(cost) -获得武器所需点数
#check
$execute unless score @s weaponCost matches $(cost).. run return run tag @s add weaponCost_failed
#minus
$scoreboard players remove @s weaponCost $(cost)

