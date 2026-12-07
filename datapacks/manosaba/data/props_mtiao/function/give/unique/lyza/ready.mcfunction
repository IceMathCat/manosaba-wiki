#撤销进度
advancement revoke @s only props_mtiao:lyza
#音效
execute at @s run playsound entity.wither.spawn master @a[distance=..5] ~ ~ ~ 1.0 1.0
#效果
execute as @s at @s if entity @a[distance=..5] run advancement grant @s only props_mtiao:hold
#粒子
function props_mtiao:give/unique/lyza/particle
#耐久
item modify entity @s weapon.mainhand {"function":"set_damage","damage":-0.34,"add":true}
#检测
execute if items entity @s weapon.mainhand minecraft:goat_horn[damage=3] run function props_mtiao:break_give/lzya