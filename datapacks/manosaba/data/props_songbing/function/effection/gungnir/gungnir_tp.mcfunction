#撤销进度
advancement revoke @s only props_songbing:gungnir

#音效
playsound item.trident.return master @s
#给予使用者tag
tag @s add gungnirthrow
#获取当前投掷物磨损值
execute if items entity @s weapon.mainhand minecraft:feather[item_model="manosaba:gungnir"] store result score @s gun_damage run data get entity @s SelectedItem.components."minecraft:damage"

#增加磨损值
scoreboard players add @s gun_damage 1

#检查是否超过耐久上限（满耐久12，达到12即损坏）
execute if score @s gun_damage matches 12.. run return run playsound minecraft:item.shield.break master @s

#面前生成参照
execute at @s run summon armor_stand ^ ^ ^1 {Marker:1b,Invisible:1b,attributes:[{id:scale,base:0.01f}],Tags:["gungnir","temp"],Silent:1b}
#储存参照坐标
execute at @s as @n[type=armor_stand,tag=gungnir] store result score @s suc_x run data get entity @s Pos[0] 1000
execute at @s as @n[type=armor_stand,tag=gungnir] store result score @s suc_y run data get entity @s Pos[1] 1000
execute at @s as @n[type=armor_stand,tag=gungnir] store result score @s suc_z run data get entity @s Pos[2] 1000
#储存玩家坐标
execute as @s store result score @s suc_x run data get entity @s Pos[0] 1000
execute as @s store result score @s suc_y run data get entity @s Pos[1] 1000
execute as @s store result score @s suc_z run data get entity @s Pos[2] 1000
#差值
execute at @s run scoreboard players operation @n[type=armor_stand,tag=gungnir] suc_x -= @s suc_x

execute at @s run scoreboard players operation @n[type=armor_stand,tag=gungnir] suc_y -= @s suc_y

execute at @s run scoreboard players operation @n[type=armor_stand,tag=gungnir] suc_z -= @s suc_z
#召唤雪球
execute at @s anchored eyes run summon armor_stand ^ ^ ^0.5 {Silent:1b,Invisible:1b,attributes:[{id:scale,base:0.01f}],NoGravity:0b,Tags:["gungnir_carrier"],Passengers:[{id:"minecraft:snowball",LeftOwner:0b,Item:{id:"minecraft:feather",components:{item_model:"manosaba:gungnir",enchantment_glint_override:1b}}}]}
#应用动量
execute as @e[type=armor_stand,tag=gungnir_carrier,sort=nearest,limit=1] store result entity @s Motion[0] double 0.002 run scoreboard players get @n[type=armor_stand,tag=gungnir] suc_x
execute as @e[type=armor_stand,tag=gungnir_carrier,sort=nearest,limit=1] store result entity @s Motion[1] double 0.002 run scoreboard players get @n[type=armor_stand,tag=gungnir] suc_y
execute as @e[type=armor_stand,tag=gungnir_carrier,sort=nearest,limit=1] store result entity @s Motion[2] double 0.002 run scoreboard players get @n[type=armor_stand,tag=gungnir] suc_z
#清除参照
kill @e[type=armor_stand,tag=gungnir]

#存储磨损值到存储空间，供落地后使用
execute store result storage props:gundamage damage int 1 run scoreboard players get @s gun_damage
#调用自循环
execute if entity @e[type=armor_stand,tag=gungnir_carrier] run schedule function props_songbing:effection/gungnir/onground 1t