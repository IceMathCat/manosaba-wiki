kill @e[tag=plugin_noa]
kill @e[type=armor_stand,tag=plugin_clue]
scoreboard players set @a pluginEmaTimer 0
scoreboard players set @a pluginNanokaTimer 0
scoreboard players set @a pluginReiaTimer 0
scoreboard players set @a pluginMeruruTimer 0
scoreboard players set @a pluginMiriaTimer 0
scoreboard players set @a pluginAnanTimer 0
scoreboard players set @a pluginAnanEffect 0
scoreboard players set @a pluginNoaTimer 0
scoreboard players set @a pluginYukiEmaTimer 0
scoreboard players set @a pluginHiroEmaTimer 0
scoreboard players set @a pluginHannaSheriiCount 0
scoreboard players set @a pluginMaagoMeruruTimer 0
scoreboard players set @a pluginMiriaAnanTimer 0
scoreboard players set #plugin:warden pluginWardenTimer 0
execute as @a[scores={ready=1,dead=0}] run function plugins:effect/koko/koko_init
execute as @a run function plugins:effect/anan/anan_end
execute as @a run function plugins:effect/sherii/sherii_remove_effect
execute as @a run function plugins:effect/hanna/hanna_remove_effect
execute as @a run attribute @s minecraft:max_health modifier remove plugin:hiro_yuki_ema
execute as @a run attribute @s minecraft:scale modifier remove plugin:noa_anan
execute as @a run function plugins:effect/linkage/hanna_sherii/hanna_sherii_remove
