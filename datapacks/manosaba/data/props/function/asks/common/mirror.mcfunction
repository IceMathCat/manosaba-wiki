advancement revoke @s only props:mirror
scoreboard players add @s Mirror 1
function props:give/common/mirror/mirror

execute if score @s Mirror matches 1 run tellraw @s [\
    "\n",\
    {"text":"镜子中投射出你清晰的倒影","color":"aqua","italic":true},\
    "\n\n"\
]
execute if score @s Mirror matches 1 run return run effect give @s minecraft:invisibility 10 0 true

execute if score @s Mirror matches 2 run tellraw @s [\
    "\n",\
    {"text":"镜面泛起血色波纹\n","color":"dark_red","italic":true},\
    {"text":"镜子中","color":"gray","italic":true},\
    {"text":"你","color":"red","hover_event":{"action":"show_text","value":{"text":"快跑！快跑！快跑！","color":"dark_red","strikethrough":true,"bold":true}},"italic":true,"bold":true},\
    {"text":"的倒影愈发","color":"gray","italic":true},\
    {"text":"模糊","color":"gray","italic":true,"bold":true},\
    "\n\n"\
]
execute if score @s Mirror matches 2 run return run effect give @s minecraft:invisibility 15 0 true

effect give @s minecraft:invisibility 20 0 true

execute if score @s Mirror matches 3 run return run tellraw @s [\
    "\n",\
    {"text":"耳边传来低语：\n\n",color:"gray"},\
    {"text":"……你以为能","color":"red","italic":true},\
    {"text":"掌控","color":"dark_red","italic":true,"bold":true},\
    {"text":"镜子？\n","color":"red","italic":true},\
    {"text":"不...镜子一直在","color":"red","italic":true},\
    {"text":"掌控","color":"dark_red","italic":true,"bold":true},\
    {"text":"你！","color":"red","italic":true},\
    "\n\n"\
]

tellraw @s [\
    {"text":"\n"},\
    {"text":"最后的声音在耳边回响：\n\n","color":"gray"},\
    {"text":"你的灵魂……将成为镜中世界\n","color":"dark_red","italic":true},\
    {"text":"永恒的","color":"dark_red","italic":true},\
    {"text":"囚徒","color":"red","bold":true,"italic":true},\
    "\n\n"\
]
kill @s
