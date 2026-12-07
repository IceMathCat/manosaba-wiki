execute store result score @s RGammo run data get entity @s SelectedItem.components."minecraft:damage"

tag @s add main_realgun
execute if score @s RGammo matches 6.. run return run schedule function props_myc:regive/unique/realgun/detect 1t


#生成位置标记
execute as @s at @s run summon armor_stand ^ ^ ^1 {Marker:1b,Invisible:1b,attributes:[{id:scale,base:0.001}],Tags:["realgun","pos"]}
#存储标记位置坐标
execute at @s as @n[type=armor_stand,tag=realgun,tag=pos] store result score @s posX run data get entity @s Pos[0] 1000
execute at @s as @n[type=armor_stand,tag=realgun,tag=pos] store result score @s posY run data get entity @s Pos[1] 1000
execute at @s as @n[type=armor_stand,tag=realgun,tag=pos] store result score @s posZ run data get entity @s Pos[2] 1000
#存储玩家初始位置坐标
execute as @s store result score @s posX run data get entity @s Pos[0] 1000
execute as @s store result score @s posY run data get entity @s Pos[1] 1000
execute as @s store result score @s posZ run data get entity @s Pos[2] 1000

#作差
execute as @s at @s run scoreboard players operation @n[type=armor_stand,tag=realgun,tag=pos] posX -= @s posX
execute as @s at @s run scoreboard players operation @n[type=armor_stand,tag=realgun,tag=pos] posY -= @s posY
execute as @s at @s run scoreboard players operation @n[type=armor_stand,tag=realgun,tag=pos] posZ -= @s posZ
#生成子弹
$execute as @s anchored eyes run summon arrow ^ ^ ^1 {Invulnerable:1b,Tags:["bullet","realgun","pre"],Motion:[0.0,0.0,0.0],Owner:$(UUID),life:1199,damage:1.5,SoundEvent:intentionally_empty,PierceLevel:4,LeftOwner:false,Passengers:[{id:"item_display",item: {count: 1, id: "minecraft:bamboo_button"}, transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.25f, 0.4375f, 0.375f], translation: [0.0f, -0.5f, 0.0f]},Tags:["bulletAP"]}]}
#修改子弹动量
execute at @s as @n[type=arrow,tag=bullet,tag=realgun,tag=pre] store result entity @s Motion[0] double 0.01 run scoreboard players get @n[type=armor_stand,tag=realgun,tag=pos] posX
execute at @s as @n[type=arrow,tag=bullet,tag=realgun,tag=pre] store result entity @s Motion[1] double 0.01 run scoreboard players get @n[type=armor_stand,tag=realgun,tag=pos] posY
execute at @s as @n[type=arrow,tag=bullet,tag=realgun,tag=pre] store result entity @s Motion[2] double 0.01 run scoreboard players get @n[type=armor_stand,tag=realgun,tag=pos] posZ
#组件尾
execute at @s run tag @n[tag=bullet,tag=realgun,tag=pre] remove pre
execute at @s run kill @n[type=armor_stand,tag=realgun,tag=pos]
#声音
execute as @s at @s run playsound props:gunshot ambient @a ~ ~ ~ 6
#后坐力
execute positioned ^ ^0.4 ^10 run rotate @s facing ~ ~ ~
#子弹数操作
execute if entity @s[gamemode=creative] run return 0
# execute store result storage props_myc:data damage int 1 run scoreboard players add @s RGammo 1
# function props_myc:regive/unique/realgun/test_mainhand with storage props_myc:data
# return 0

scoreboard players add @s RGammo 1
schedule function props_myc:regive/unique/realgun/detect 1t
