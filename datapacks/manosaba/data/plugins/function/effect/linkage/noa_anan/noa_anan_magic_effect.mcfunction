#传入 {num}
execute store result score @s pluginsRandom run random value 1..6

$execute if score @s pluginsRandom matches 1 run summon zombie ~ ~ ~ {Tags:[plugin_noa],Team:"num$(num)",equipment:{}}
$execute if score @s pluginsRandom matches 2 run summon skeleton ~ ~ ~ {Tags:[plugin_noa],Team:"num$(num)",equipment:{}}
$execute if score @s pluginsRandom matches 3 run summon slime ~ ~ ~ {Tags:[plugin_noa],Team:"num$(num)",equipment:{}}
$execute if score @s pluginsRandom matches 4 run summon husk ~ ~ ~ {Tags:[plugin_noa],Team:"num$(num)",equipment:{}}
$execute if score @s pluginsRandom matches 5 run summon spider ~ ~ ~ {Tags:[plugin_noa],Team:"num$(num)",equipment:{}}
$execute if score @s pluginsRandom matches 6 run summon witch ~ ~ ~ {Tags:[plugin_noa],Team:"num$(num)",equipment:{}}
