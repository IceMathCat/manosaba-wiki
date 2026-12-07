
scoreboard players set @s Playing 1
scoreboard players set @s ready 1
scoreboard players set @s dead 0
scoreboard players set @s num 5
scoreboard players set @s MP 999
team join num5 @s

## every tick progress

##>初始化

#玩家骑乘reset
#function manosaba:chair/player_rider/player_ride_reset
#function manosaba:chair/player_rider/player_ride_init

##玩家reset
execute as @s run function manosaba:framework/reset/player_start

##start sta.
scoreboard players set manosaba:data Gaming 1

##粒子调用
function props:effection/common/notebook/book_particle

##任务组件初始化
function tasks:task_init

#sec
scoreboard players operation @s gameSec = manosaba:data gameSec

##循环组件开始
#游戏进程
function manosaba:game/game_progress
function manosaba:game/game_progress_3t
function manosaba:game/game_progress_5t
function manosaba:game/game_progress_1s
function manosaba:game/game_progress_30s
#地点显示
function manosaba:location/location_titles/area_test/area_test_ask
#玩家属性
function manosaba:framework/players/cd1/minus
function manosaba:framework/players/cd2/minus
function manosaba:framework/players/mp/regeneration

#道具部分reset
function props:props_sec
function props:props_reset
function props_myc:props_reset

#饰品部分reset
function plugins:plugins_reset
function plugins:plugin_sec
function plugins:plugin_tick

# #残骸部分reset
#function wreckage:wreckage_reset
#function wreckage:wreckage_tick
#function wreckage:wreckage_sec

#可破坏物部分reset
function destructible:main/destructible_init
function destructible:main/destructible_tick
