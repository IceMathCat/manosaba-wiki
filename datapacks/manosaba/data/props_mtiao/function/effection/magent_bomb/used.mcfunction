#
#tag @n[type=armor_stand,tag=magnet_bomb_marker,limit=1,distance=3] add checked
#tag @n[type=armor_stand,tag=magnet_bomb_marker,limit=1,distance=3] add ready
#清除计划
#schedule clear props_mtiao:effection/magent_bomb/attain 
#移除进度
advancement revoke @s only props_mtiao:use_bomb
advancement revoke @s only props_mtiao:attain_bomb
#记录放置者num
#execute store result entity @e[type=minecraft:armor_stand,tag=magnet_bomb_marker,sort=nearest,limit=1] data.owner_num int 1 run scoreboard players get @s num
#可视展示实体
#execute at @e[type=minecraft:armor_stand,tag=magnet_bomb_marker,sort=nearest,limit=1] run summon minecraft:item_display ~ ~ ~ {Passengers: [{id: "minecraft:item_display",Tags:["magnet_bomb_visual"],item: {count: 1, id: "minecraft:trial_spawner"},Tags:["magnet_bomb_visual"],transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.22159092f, 0.22159092f, 0.22159092f], translation: [0.0f, 0.0f, 0.0f]}}, {block_state: {Name: "minecraft:respawn_anchor", Properties: {charges: "4"}}, id: "minecraft:block_display",Tags:["magnet_bomb_visual"], transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.13636364f, 0.13636364f, 0.13636364f], translation: [-0.06818182f, -0.06818182f, -0.06818182f]}}], item: {count: 1, id: "minecraft:red_stained_glass"}, Tags:["magnet_bomb_visual"],transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.1875f, 0.1875f, 0.1875f], translation: [0.0f, 0.0f, 0.0f]}}
#音效
#execute at @e[type=minecraft:armor_stand,tag=magnet_bomb_marker,sort=nearest,limit=1] run playsound entity.tnt.primed master @a ~ ~ ~ 1
#计时初始
#scoreboard players set @e[type=minecraft:armor_stand,tag=host,sort=nearest,limit=1] bomb_timer 100
#启用自调用计时
#execute as @e[type=minecraft:armor_stand,tag=host,sort=nearest,limit=1] run function props_mtiao:effection/magent_bomb/bomb_tick

say jimthegreatLLL