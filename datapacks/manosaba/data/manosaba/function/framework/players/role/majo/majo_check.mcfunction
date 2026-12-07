##接受参数 $(num)

#Presupposition
execute as @p[tag=majo,scores={ready=1,dead=0}] run scoreboard players set @s role 3
execute if entity @p[tag=majo,scores={ready=1,dead=0}] run return run function manosaba:framework/players/role/assign_complete
#random
$scoreboard players set @a[scores={num=$(num)}] majoFinalize 0
$execute as @a[scores={num=$(num)}] store result score @s majoFinalize run random value 1..100
#level prob check
$execute as @a[scores={num=$(num),majoProb=20,majoFinalize=1..90}] run scoreboard players set @s role 3
$execute as @a[scores={num=$(num),majoProb=17..19,majoFinalize=1..80}] run scoreboard players set @s role 3
$execute as @a[scores={num=$(num),majoProb=14..16,majoFinalize=1..70}] run scoreboard players set @s role 3
$execute as @a[scores={num=$(num),majoProb=11..13,majoFinalize=1..60}] run scoreboard players set @s role 3
$execute as @a[scores={num=$(num),majoProb=8..10,majoFinalize=1..50}] run scoreboard players set @s role 3
$execute as @a[scores={num=$(num),majoProb=5..7,majoFinalize=1..40}] run scoreboard players set @s role 3
$execute as @a[scores={num=$(num),majoProb=1..4,majoFinalize=1..30}] run scoreboard players set @s role 3
#success
execute if entity @a[scores={ready=1,dead=0,role=3}] run function manosaba:framework/players/role/assign_complete
#if no majo
execute unless entity @a[scores={ready=1,dead=0,role=3}] run schedule function manosaba:framework/players/role/majo/majo_retry 1t
