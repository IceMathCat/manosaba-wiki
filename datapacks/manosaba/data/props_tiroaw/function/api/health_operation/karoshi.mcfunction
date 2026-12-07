clear @s[tag=katana] minecraft:beacon[item_model="manosaba:katana"]
tellraw @s[tag=katana] {text:"\n现在，一切都被夺去了\n",color:dark_red,italic:true,bold:true}
execute if entity @s[tag=katana] run kill @s
execute if entity @s[tag=katana] run return 1

tellraw @s {text:"\n你没能挺过这一次的惩罚\n",color:dark_red,italic:true,bold:true}
kill @s