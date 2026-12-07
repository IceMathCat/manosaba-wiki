#role reset
scoreboard players reset * role

#all role -> 0
scoreboard players set @a[scores={ready=1}] role 0

#senior role -> -1
scoreboard players set @a[tag=senior,scores={ready=1}] role -1
#senior tag(-)
tag @a[tag=senior,scores={ready=1,role=-1}] remove senior

##共犯
#score 0
scoreboard players set role:online alive 0
execute store result score const alive run data get storage manosaba:data accomplice_per_player

#共犯数量计算
execute as @a[scores={ready=1}] run scoreboard players add role:online alive 1
scoreboard players operation role:online alive /= const alive
#共犯分配调用
execute if score role:online alive matches 1.. run function manosaba:framework/players/role/accomplice/accomplice_assign
##魔女
#魔女分配
function manosaba:framework/players/role/majo/majo_assign with storage role:data





