##由ask调用

#调试信息
# execute as MuYuanCHU_ at @s run playsound entity.experience_orb.pickup
## 1F
#玄关大厅
execute as @s[x=452,y=4,z=411,dx=-23,dy=9,dz=37] unless entity @s[scores={location=-1}] unless entity @s[scores={location=1}] run scoreboard players set @s location 1
#会客厅
execute as @s[x=451,y=5,z=524,dx=-21,dy=9,dz=-43] unless entity @s[scores={location=-2}] unless entity @s[scores={location=1}] run scoreboard players set @s location 2
#女厕
execute as @s[x=483,y=4,z=521,dx=-29,dy=7,dz=-14] unless entity @s[scores={location=-3}] unless entity @s[scores={location=1}] run scoreboard players set @s location 3
#中庭
execute as @s[x=455,y=-1,z=490,dx=42,dy=15,dz=-42] unless entity @s[scores={location=-4}] unless entity @s[scores={location=4}] run scoreboard players set @s location 4
#杂物处  
execute as @s[x=507,y=5,z=506,dx=-12,dy=6,dz=12] unless entity @s[scores={location=-5}] unless entity @s[scores={location=5}] run scoreboard players set @s location 5
#医务室
execute as @s[x=508,y=4,z=535,dx=37,dy=11,dz=25] unless entity @s[scores={location=-6}] unless entity @s[scores={location=6}] run scoreboard players set @s location 6
#淋浴房
execute as @s[x=504,y=5,z=491,dx=25,dy=9,dz=-44] unless entity @s[scores={location=-7}] unless entity @s[scores={location=7}] run scoreboard players set @s location 7
#食堂
execute as @s[x=384,y=5,z=452,dx=25,dy=6,dz=-22] unless entity @s[scores={location=-8}] unless entity @s[scores={location=8}] run scoreboard players set @s location 8
#后厨
execute as @s[x=385,y=5,z=456,dx=24,dy=6,dz=8] unless entity @s[scores={location=-9}] unless entity @s[scores={location=9}] run scoreboard players set @s location 9
#接客室
execute as @s[x=465,y=-6,z=436,dx=15,dy=5,dz=10] unless entity @s[scores={location=-10}] unless entity @s[scores={location=10}] run scoreboard players set @s location 10
#客房
execute as @s[x=506,y=16,z=442,dx=34,dy=22,dz=21] unless entity @s[scores={location=-20}] unless entity @s[scores={location=10}] run scoreboard players set @s location 20
## 2F
#二楼大厅
execute as @s[x=450,y=17,z=412,dx=-20,dy=8,dz=36] unless entity @s[scores={location=-11}] unless entity @s[scores={location=11}] run scoreboard players set @s location 11
#二楼客厅
execute as @s[x=450,y=17,z=481,dx=-19,dy=8,dz=42] unless entity @s[scores={location=-12}] unless entity @s[scores={location=12}] run scoreboard players set @s location 12
#娱乐室
execute as @s[x=502,y=16,z=503,dx=23,dy=9,dz=-37] unless entity @s[scores={location=-13}] unless entity @s[scores={location=13}] run scoreboard players set @s location 13
#诺亚的画室
execute as @s[x=453,y=17,z=425,dx=27,dy=6,dz=21] unless entity @s[scores={location=-14}] unless entity @s[scores={location=14}] run scoreboard players set @s location 14
#图书馆
execute as @s[x=422,y=17,z=426,dx=-34,dy=15,dz=57] unless entity @s[scores={location=-18}] unless entity @s[scores={location=18}] run scoreboard players set @s location 18
#展览厅
execute as @s[x=454,y=17,z=517,dx=45,dy=14,dz=-24] unless entity @s[scores={location=-19}] unless entity @s[scores={location=19}] run scoreboard players set @s location 19

## B1F
#监牢
execute as @s[x=434,y=-12,z=529,dx=90,dy=7,dz=9] unless entity @s[scores={location=-15}] unless entity @s[scores={location=15}] run scoreboard players set @s location 15
#焚烧炉
execute as @s[x=490,y=-2,z=438,dx=21,dy=-10,dz=-36] unless entity @s[scores={location=-16}] unless entity @s[scores={location=16}] run scoreboard players set @s location 16
#惩罚室
execute as @s[x=395,y=-5,z=420,dx=38,dy=-7,dz=-9] unless entity @s[scores={location=-17}] unless entity @s[scores={location=17}] run scoreboard players set @s location 17

#调用显示分配
function manosaba:location/location_titles/anim/title_assign
# #自调用
# schedule function manosaba:location/location_titles/area_test/area_test_main 20t