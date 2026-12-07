#advancement reset
advancement revoke @s only minigames:g1/attack

##legal check
#failed
execute if score @s miniFailed matches 1 run return fail
#operation
execute if score @s g1Operation matches 1.. run return fail
#accumulate
execute if score @s g1Accumulate matches 0 run playsound manosaba:illegal ambient @s ~ ~ ~ 1
execute if score @s g1Accumulate matches 0 run return run tellraw @s [{text:"*  ",color:white,italic:false},{text:"当前攻击点数为 0 ，请先使用『集』积攒攻击点数！",color:red,italic:true}]

#temp tag +
tag @s add g1Attack

##attack
##视线检测
tag @s add g1Detect
summon armor_stand ~ ~ ~ {\
    attributes:[{id:scale,base:0.1f}],\
    Tags:["g1Detect"],\
    Marker:true,\
    Silent: true\
}
execute rotated as @s positioned ^ ^ ^4 run tp @n[type=armor_stand,tag=g1Detect] ~ ~ ~ facing entity @s

#atk1
execute if score @s g1Accumulate matches 1 anchored eyes positioned ^ ^ ^16 rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^0.5 \
rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^1 \
rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^2 \
rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^4 \
rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^8 \
run function minigames:mini1/interaction_props/effection/attack_degree/attack1

#atk2
execute if score @s g1Accumulate matches 2 anchored eyes positioned ^ ^ ^16 rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^0.5 \
rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^1 \
rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^2 \
rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^4 \
rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^8 \
run function minigames:mini1/interaction_props/effection/attack_degree/attack2

#atk3
execute if score @s g1Accumulate matches 3 anchored eyes positioned ^ ^ ^16 rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^0.5 \
rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^1 \
rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^2 \
rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^4 \
rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^8 \
run function minigames:mini1/interaction_props/effection/attack_degree/attack3

#atk4
execute if score @s g1Accumulate matches 4 anchored eyes positioned ^ ^ ^16 rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^0.5 \
rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^1 \
rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^2 \
rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^4 \
rotated as @n[limit=2,tag=g1Detect] positioned ^ ^ ^8 \
run function minigames:mini1/interaction_props/effection/attack_degree/attack4

##延迟触发玩家死亡检测
schedule function minigames:mini1/main/deadtest 2t replace

#tail
kill @n[type=armor_stand,tag=g1Detect]
tag @s remove g1Detect

##sound
execute as @s at @s run playsound entity.dragon_fireball.explode ambient @a ~ ~ ~ 8 0.8
execute as @s at @s run playsound block.beacon.deactivate ambient @a ~ ~ ~ 8 1.5

##accumulate reset
scoreboard players set @s g1Accumulate 0

#temp tag -
tag @s remove g1Attack

##clear
clear @s

#operation
scoreboard players set @s g1Operation 1
