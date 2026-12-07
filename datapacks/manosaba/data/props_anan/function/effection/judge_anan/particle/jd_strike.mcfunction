#光柱
execute at @s run particle minecraft:end_rod ~ ~4 ~ 0 5 0 0.05 300 force
#内层光柱
execute at @s run particle minecraft:dust{color:[1.0,0.7,0.0],scale:2.0} ~ ~4 ~ 0 5 0 0.05 200 force
#核心光柱
execute at @s run particle minecraft:dust{color:[1.0,0.2,0.0],scale:2.5} ~ ~3 ~ 0 4 0 0.05 150 force

#落地冲击波
execute at @s run particle minecraft:end_rod ~ ~0.5 ~ 4.0 0 4.0 0.1 200 force
execute at @s run particle minecraft:dust{color:[1.0,0.6,0.0],scale:1.8} ~ ~0.5 ~ 3.0 0 3.0 0.1 150 force
execute at @s run particle minecraft:dust{color:[1.0,0.2,0.0],scale:1.5} ~ ~0.5 ~ 2.0 0 2.0 0.1 100 force

#爆炸核心
execute at @s run particle minecraft:explosion_emitter ~ ~1 ~ 0 0 0 0 1 force
execute at @s run particle minecraft:dust{color:[1.0,1.0,1.0],scale:3.0} ~ ~1 ~ 2.0 0 2.0 0.2 200 force
execute at @s run particle minecraft:end_rod ~ ~1 ~ 1.5 0 1.5 0.2 150 force

#升腾的火焰
execute at @s run particle minecraft:dust{color:[1.0,0.4,0.0],scale:1.5} ~ ~0.5 ~ 1.5 2.5 1.5 0.1 150 force
execute at @s run particle minecraft:end_rod ~ ~0.5 ~ 1.0 2.0 1.0 0.05 100 force

#音效
execute at @s run playsound minecraft:entity.lightning_bolt.impact master @a ~ ~ ~ 1 1