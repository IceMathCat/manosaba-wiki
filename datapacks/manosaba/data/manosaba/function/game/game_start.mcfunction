##>sound
stopsound @a

#times
title @a times 10 70 20
#title
title @a title ""
title @a subtitle [{text:"『囚庭演定』 ",color:"#ED777F",italic:false,bold:true},{text:"即将开始！",color:"green",italic:false,bold:false}]

##>初始化

##玩家actionbar位置占用状态
function manosaba:framework/players/always_title/always_title_loop

##记录值初始化
data modify storage game:logs logs set value []
data remove storage game:logs log_check

##记录本局游戏玩家数
execute as @a[scores={ready=1}] run scoreboard players add manosaba:data ready 1

##玩家reset
execute as @a[scores={ready=1}] run function manosaba:framework/reset/player_start
execute as @a[scores={ready=1}] run function damage:damage_reset

##start sta.
scoreboard players set manosaba:data Gaming 1
scoreboard players set manosaba:data judge_start 0
scoreboard players set @a[scores={ready=1}] Playing 1

# #debug
# say 2

##粒子调用
function props:effection/common/notebook/book_particle

##任务组件初始化
function tasks:task_init

##循环组件开始
#观察者限制组件
function manosaba:spectator/limit_progress
#游戏进程
function manosaba:game/game_progress
function manosaba:game/game_progress_1s
function manosaba:game/game_progress_3t
function manosaba:game/game_progress_5t
function manosaba:game/game_progress_5s
function manosaba:game/game_progress_30s
#地点显示
function manosaba:location/location_titles/area_test/area_test_ask
#玩家属性
function manosaba:framework/players/cd1/minus
function manosaba:framework/players/cd2/minus


#道具部分reset
function props:props_reset
function props_myc:props_reset
function props_tiroaw:reset
function props:props_sec

#可破坏物reset
function destructible:main/destructible_init
function destructible:main/destructible_tick

#任务reset
function tasks:task_frame/task_reset

# #残骸部分reset
#function wreckage:wreckage_reset
#function wreckage:wreckage_tick
#function wreckage:wreckage_sec

# #debug
# say 3

#职业分配准备人数
scoreboard players set role:data.ready alive 0
execute as @a[scores={ready=1}] run scoreboard players add role:data.ready alive 1
#storage
execute store result storage role:data ready int 1.0 run scoreboard players get role:data.ready alive
#调用开始动画

scoreboard players set manosaba:data start_displayT 20
function manosaba:game/game_start_display

#daylihgt cycle
gamerule doDaylightCycle true
#time 
time set 0

# #debug
# say 4
