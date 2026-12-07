scoreboard players set @s corpse_report 0
execute at @s unless entity @e[type=mannequin,distance=..3,tag=!overdate,scores={discovered=0},limit=1] run return run tellraw @s {text:"*  周围没有尸体",color:yellow}

##全局
#stopsound
stopsound @a

#任务条白色
execute if score manosaba:data taskT matches 19.. run bossbar set task1 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task2 color white 
execute if score manosaba:data taskT matches 19.. run bossbar set task3 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task4 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task5 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task6 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task7 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task8 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task9 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task10 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task11 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task12 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task13 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task14 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task15 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task16 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task17 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task18 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task19 color white
execute if score manosaba:data taskT matches 19.. run bossbar set task20 color white
execute if score manosaba:data taskT matches 19.. run bossbar set taskgroup color white

#scoreboard players set manosaba:data deadMT 1
execute as @s at @s as @e[type=mannequin,tag=Corpse,tag=!overdate,distance=..3,scores={discovered=0}] at @s run particle minecraft:electric_spark ~ ~1 ~ 1 1 1 0.3 128 force @a[distance=..32]
execute as @s at @s as @e[type=mannequin,tag=Corpse,tag=!overdate,distance=..3,scores={discovered=0}] at @s run playsound entity.ender_eye.death ambient @a ~ ~ ~ 1 1.1
scoreboard players set manosaba:data judging 1
scoreboard players set manosaba:data discoverT 20

#蒲公英标记
execute if score #supplies:frame dandelion_bool matches 0 at @s as @e[type=mannequin,distance=..3,tag=!overdate,scores={discovered=0},limit=1] run function supplies:type/special/dandelion_mark

#尸体
execute at @s as @e[type=mannequin,distance=..3,tag=!overdate,scores={discovered=0}] run team join Corpse_discovered
execute at @s as @e[type=mannequin,tag=Corpse,tag=!overdate,distance=..3,scores={discovered=0}] at @s run effect give @s glowing 80 255 true
execute at @s as @e[type=mannequin,distance=..3,tag=!overdate,scores={discovered=0}] run scoreboard players set @s discovered 1

#玩家个人
scoreboard players add @s case 1
scoreboard players add @s[scores={ready=1,dead=0,role=1}] dwitchProg 10
scoreboard players add @s score 150
tag @s add discover
tellraw @s [{text:"*  ",color:white,italic:false},{text:"你发现了一具新确认死亡玩家的尸体，上报中...",color:red,italic:false}]

#调用display
function manosaba:framework/corpse/corpse_display

