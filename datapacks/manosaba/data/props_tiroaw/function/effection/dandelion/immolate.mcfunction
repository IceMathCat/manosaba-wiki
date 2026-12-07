advancement revoke @s only props_tiroaw:immolate
execute store result score @s using_time run time query gametime
execute if score @s immolate matches -1 run function props_tiroaw:asks/common/immolate
execute if score @s immolate matches -1 run tag @s add using_dagger
execute if score @s immolate matches -1 run title @s times 10 100 10
execute if score @s immolate matches 0 run title @s title {"text":"刀尖指向胸膛","color":"#f7b6b6","bold":true}
execute if score @s immolate matches 0 run title @s subtitle {"text":"我愿将这无用的躯壳粉碎","color":"white","bold":true}
execute if score @s immolate matches 50 run title @s subtitle {"text":"将这充满罪恶的灵魂焚烧…","color":"white","bold":true}
execute if score @s immolate matches 100 run title @s title {"text":"胸膛绽出血花","color":"#FF681F","bold":true}
execute if score @s immolate matches 100 run title @s subtitle {"text":"只求换取那一瞬间的奇迹。","color":"white","bold":true}
execute if score @s immolate matches 150 run title @s subtitle {"text":"不需要被原谅，","color":"white","bold":true}
execute if score @s immolate matches 200 run title @s title {"text":"刀锋刺入心脏","color":"red","bold":true}
execute if score @s immolate matches 200 run title @s subtitle {"text":"也不需要被记住。","color":"white","bold":true}
execute if score @s immolate matches 240 run title @s subtitle {"text":"只要……","color":"white","bold":true}
execute if score @s immolate matches 260 run title @s subtitle {"text":"只要你能再次睁开眼睛，","color":"white","bold":true}
execute if score @s immolate matches 297 run function props_tiroaw:asks/unique/rebrith
execute if score @s immolate matches 298 run kill @s
execute if score @s immolate matches 299 run tag @e[type=mannequin,limit=1,sort=nearest] add reborn_point
execute if score @s immolate matches 300 run title @s title {"text":"心脏就此停歇","color":"dark_red","bold":true}
execute if score @s immolate matches 300 run title @s subtitle {"text":"哪怕那个世界里早已没有了我的位置…","color":"white","bold":true}




