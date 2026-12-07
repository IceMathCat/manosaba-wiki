scoreboard players set @s pluginNoaTimer 0

#诺亚-希罗 联动效果
execute if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] \
at @s run function plugins:effect/linkage/hiro_noa/hiro_noa_effect

#诺亚-安安 联动效果判定
execute if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:anan"] \
at @s run return run function plugins:effect/linkage/noa_anan/noa_anan_magic

execute store result score @s pluginsRandom run random value 0..30
execute if score @s pluginsRandom matches 1 run summon cow ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 2 run summon sheep ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 3 run summon chicken ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 4 run summon pig ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 5 run summon cat ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 6 run summon wolf ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 7 run summon bee ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 8 run summon allay ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 9 run summon cod ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 10 run summon rabbit ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 11 run summon squid ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 12 run summon turtle ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 13 run summon parrot ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 14 run summon axolotl ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 15 run summon bat ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 16 run summon fox ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 17 run summon frog ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 18 run summon glow_squid ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 19 run summon salmon ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 20 run summon tropical_fish ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 21 run summon armadillo ~ ~ ~ {Tags:[plugin_noa]}

execute if score @s pluginsRandom matches 22 run summon shulker ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 23 run summon llama ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 24 run summon goat ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 25 run summon pufferfish ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 26 run summon silverfish ~ ~ ~ {Tags:[plugin_noa]}
execute if score @s pluginsRandom matches 27 run summon spider ~ ~ ~ {Tags:[plugin_noa]}

execute if score @s pluginsRandom matches 28 run summon zombie ~ ~ ~ {Tags:[plugin_noa],equipment:{}}
execute if score @s pluginsRandom matches 29 run summon skeleton ~ ~ ~ {Tags:[plugin_noa],equipment:{}}

execute if score @s pluginsRandom matches 30 run summon cat ~ ~ ~ \
{Tags:[plugin_noa],Sitting:true,CollarColor:14,variant:white,CustomName:"楚沐缘",CustomNameVisible:true}
