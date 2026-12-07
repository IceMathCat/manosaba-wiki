#检查使用
#execute at @a as @a if entity @e[type=armor_stand,tag=checked] run return 0
#execute at @a as @a if entity @e[type=armor_stand,tag=!ready,sort=nearest,limit=1,distance=..3] run advancement grant @s only props_mtiao:use_bomb
#自调用循环
#schedule function props_mtiao:effection/magent_bomb/attain 1t replace