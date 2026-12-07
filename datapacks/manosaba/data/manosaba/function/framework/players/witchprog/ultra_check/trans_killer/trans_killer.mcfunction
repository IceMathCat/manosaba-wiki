#sound
execute as @s at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 0.5 0.1

#talent_prohibit
execute if score @s TalentSort matches 6 run return run tellraw @s [{text:"* ",color:white},{text:" 似乎有一种难以抑制的杀意自你的内心萌生...",color:red,italic:true},{text:"但这压不倒你!",color:"#C0C0C0"}]

#tellraw
tellraw @s [{text:"* ",color:white},{text:" 似乎有一种难以抑制的杀意自你的内心萌生...",color:red,italic:true}]
#temp tag (+)
tag @s add trans_killer
#effect
effect give @s regeneration infinite 1 true

#score weaponCost
scoreboard players set @s weaponCost 6

##静态存储更新 & 全局记录写入
#storage clear
data remove storage game:role_trans num
data remove storage game:role_trans name
#num get
execute store result storage game:role_trans num int 1.0 run scoreboard players get @s num
#time get
execute store result storage game:role_trans day int 1.00 run scoreboard players get manosaba:data day
execute store result storage game:role_trans taskC int 1.00 run scoreboard players get manosaba:data taskC
execute store result storage game:role_trans taskT int 1.00 run scoreboard players get manosaba:data taskT

#attribute
attribute @s attack_damage modifier remove manosaba:role1

#func macro
function manosaba:framework/players/witchprog/ultra_check/trans_killer/trans_killer_data with storage game:role_trans

#title schedule
schedule function manosaba:framework/players/role/role_assign/killermajo/killer_msg1 5s replace