#撤销进度
advancement revoke @s only props_mtiao:vampire_using
#自伤
damage @s 19 indirect_magic
#增加耐久
item modify entity @s weapon.mainhand {"function":"set_damage","damage":1,"add":true}
#检测满耐久替换
execute if items entity @s weapon.mainhand minecraft:feather[damage=0] run function props_mtiao:break_give/vampire