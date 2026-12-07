#生成导航点
execute as @n[type=armor_stand,tag=1F,tag=FSwitch,tag=WayPoint] at @s run summon armor_stand ~ ~ ~ {Tags:[Line1down],Marker:true,Invisible:true,NoGravity:true}
#初始化路径点状态
scoreboard players set @e[tag=Line1,tag=WayLine] line1down 0
#设置可见状态
scoreboard players set @s line1down 1
#调用循环进程
function manosaba:location/navigation/fswitch/line1/guide_down
