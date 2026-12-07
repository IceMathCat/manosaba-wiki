scoreboard players set @s bleed_stat 300
scoreboard players add @s bleed_degree 1
damage @s 2 player_attack
stopsound @a * minecraft:entity.player.burp
playsound minecraft:entity.player.attack.weak player @a ~ ~ ~ 1 0 1
summon area_effect_cloud -113.0 32 469.5 {Radius:4,RadiusPerTick:0.03,Duration:100,custom_particle:{type:item,item:nether_wart_block}}
schedule function manosaba:framework/tribunal/execution/anim/9/ex9_use_dagger_10t 10t
