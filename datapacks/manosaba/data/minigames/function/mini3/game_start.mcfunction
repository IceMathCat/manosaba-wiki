#stopsound
stopsound @a[scores={Playing=2}]

#调用初始化
function minigames:mini3/init/score_init
#重置
function minigames:mini3/init/reset

#调用简介API
function minigames:api/start_msg {\
    name:"描边射手",\
    color:"#ffd500",\
    desc:"每隔一段时间你会获得随机箭：它们都有对敌人的治疗效果\n不要射中敌人！\n你也可以射自己来治疗自己",\
    target:"击败你眼前的一切对手！",\
}

#sound
execute as @a[scores={Playing=2}] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.5 1.25

#attribute
execute as @a[scores={Playing=2}] run function minigames:mini3/init/attributes_add
execute as @a[scores={Playing=2}] run function minigames:mini3/init/attributes_remove
#stat set
scoreboard players set minigame:data miniGaming 1

#bgm
schedule function minigames:mini3/main/bgm_start 5s
#重置地图（结构方块）
fill 22 22 2078 23 22 2077 minecraft:redstone_block
#tp
tp @a[scores={Playing=2}] 23.5 32 2078.5
#隐身&无敌
effect give @a[scores={Playing=2}] invisibility 15 0 true
effect give @a[scores={Playing=2}] resistance 15 5 true
effect give @a[scores={Playing=2}] instant_health 20 2 true

#随机模式
execute store result score minigame:data g3randomMode run random value 1..10
#scoreboard players set minigame:data g3randomMode 10
execute if score minigame:data g3randomMode matches 7..9 run title @a[scores={Playing=2}] title ["",{"sprite":"item/creeper_spawn_egg"},{"text":"疯","bold":true,"color":"red"},{"text":"狂","bold":true},{"text":"模","bold":true,"color":"red"},{"text":"式","bold":true},{"sprite":"item/creeper_spawn_egg"}]
execute if score minigame:data g3randomMode matches 7..9 run title @a[scores={Playing=2}] subtitle ["",{"text":"你的血量上限变为","color":"white"},{"text":"50","color":"red"},{"text":"，","color":"white"},"本场游戏中，",{"text":"只会出现","color":"yellow"},{"text":"紫色品质的箭","color":"dark_purple"},"！"]
execute if score minigame:data g3randomMode matches 7..9 as @a[scores={Playing=2}] run attribute @s max_health base set 50
execute if score minigame:data g3randomMode matches 10 as @a[scores={Playing=2}] run title @a[scores={Playing=2}] title ["",{"sprite":"item/spectral_arrow"},{"text":"谁是狙神","bold":true,"color":"gold"},{"text":"（房主有神器）","bold":true,"color":"yellow"},{"sprite":"item/spectral_arrow"}]
execute if score minigame:data g3randomMode matches 10 as @a[scores={Playing=2}] run title @a[scores={Playing=2}] subtitle ["你获得",{"text":"弩","color":"yellow"},"而不是弓，本场游戏中，",{"text":"只会出现","color":"yellow"},{"text":"光粒","color":"gold"}]

#道具
schedule function minigames:mini3/main/loot 2s
execute if score minigame:data g3randomMode matches 1..9 run give @a[scores={Playing=2}] bow[custom_name=[{"text":"弓","bold":true,"italic":false,"color":"#7b5f24"}],lore=["",[{"text":"平凡的武器，但是你的箭可不平凡","color":"white"}]],enchantment_glint_override=true,unbreakable={}]
execute if score minigame:data g3randomMode matches 10 run give @a[scores={Playing=2}] crossbow[custom_name=[{"text":"弩WM","bold":true,"italic":false,"color":"#7b5f24"}],lore=["",[{"text":"其实只是一把普通的弩","color":"white"}]],enchantment_glint_override=true,unbreakable={}]
#开始主进程
schedule function minigames:mini3/main/game_process 5s
schedule function minigames:mini3/main/glowing 30s