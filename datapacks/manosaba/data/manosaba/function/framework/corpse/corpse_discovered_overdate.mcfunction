##全局

#stopsound
stopsound @a[distance=..24]
#playsound
execute as @a[distance=..24,scores={volume=3}] at @s run playsound manosaba:be_killed ambient @s ~ ~ ~ 0.3
execute as @a[distance=..24,scores={volume=2}] at @s run playsound manosaba:be_killed ambient @s ~ ~ ~ 0.2
execute as @a[distance=..24,scores={volume=1}] at @s run playsound manosaba:be_killed ambient @s ~ ~ ~ 0.1

# scoreboard players set manosaba:data deadMT 1
execute as @s at @s as @e[type=mannequin,tag=Corpse,tag=overdate,distance=..3,scores={discovered=0}] at @s run particle minecraft:electric_spark ~ ~1 ~ 1 1 1 0.3 128 force @a[distance=..32]
execute as @s at @s as @e[type=mannequin,tag=Corpse,tag=overdate,distance=..3,scores={discovered=0}] at @s run playsound entity.ender_eye.death ambient @a ~ ~ ~ 1 1.1
#尸体
execute at @s as @e[type=mannequin,distance=..3,tag=overdate,scores={discovered=0}] run team join Corpse_overdate
execute as @s at @s as @e[type=mannequin,tag=Corpse,tag=overdate,distance=..3,scores={discovered=0}] at @s run effect give @s glowing 80 255 true
execute at @s as @e[type=mannequin,distance=..3,tag=overdate,scores={discovered=0}] run scoreboard players set @s discovered 1

#玩家个人
scoreboard players add @s case 1
scoreboard players add @s[scores={ready=1,dead=0,role=1}] dwitchProg 10
scoreboard players add @s score 150
tellraw @s [{text:"*  ",color:white,italic:false},{text:"你发现了一具上轮已确认死亡玩家的尸体...",color:red,italic:false}]


