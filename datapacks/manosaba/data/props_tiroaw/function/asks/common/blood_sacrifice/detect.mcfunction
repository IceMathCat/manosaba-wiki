advancement revoke @s only props_tiroaw:blood_sacrifice
execute unless entity @s[gamemode=creative] run function props_tiroaw:give/common/orange/dagger

scoreboard players set @s bleed_degree 3
scoreboard players set @s bleed_stat 160
tellraw @s [{text:"* ",color:white,italic:false},{text:"异常状态:",color:yellow,italic:true},{text:"『静脉出血』",color:dark_red,italic:true,bold:true,hover_event:{action:"show_text",value:[{text:"中小静脉破损所致出血，较快损失生命值，难以自愈",color:gray}]}}]

execute as @s if items entity @s weapon.mainhand minecraft:exposed_copper[item_model="manosaba:wooden_prison_warden"] run function props_tiroaw:regive/unique/prison_warden/main_wooden
execute as @s if items entity @s weapon.offhand minecraft:exposed_copper[item_model="manosaba:wooden_prison_warden"] run function props_tiroaw:regive/unique/prison_warden/off_wooden
execute as @s if items entity @s weapon.mainhand minecraft:bell[item_model="manosaba:katana"] run function props_tiroaw:regive/common/activatied_katana/main_katana
execute as @s if items entity @s weapon.offhand minecraft:bell[item_model="manosaba:katana"] run function props_tiroaw:regive/common/activatied_katana/off_katana