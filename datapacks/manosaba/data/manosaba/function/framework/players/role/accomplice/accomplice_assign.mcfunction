#c -1
scoreboard players remove role:online alive 1

#assign accomplice
execute unless entity @a[scores={ready=1,role=0},tag=accomplice] run scoreboard players set @r[scores={ready=1,role=0}] role 2

#Presupposition
scoreboard players set @r[scores={ready=1,role=0},tag=accomplice] role 2
tag @a[scores={ready=1,role=2},tag=accomplice] remove accomplice

#cycle test
execute if score role:online alive matches 1.. run function manosaba:framework/players/role/accomplice/accomplice_assign
