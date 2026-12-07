# #debug
# tellraw @a {text:"[ABS] relic_abs run",color:light_purple}

#const -1 definite
scoreboard players set const EditCorpse -1
#temp = @s edc
scoreboard players operation temp EditCorpse = @s EditCorpse
#temp abs
scoreboard players operation temp EditCorpse *= const EditCorpse
#storage
execute store result storage relic:edit num int 1.0 run scoreboard players get temp EditCorpse
#temp edc -1
scoreboard players operation dz EditCorpse = temp EditCorpse
scoreboard players remove dz EditCorpse 1
#storage for dz
execute store result storage relic:edit dz int 1.0 run scoreboard players get dz EditCorpse

#初次映射
execute as @a[tag=inv_changed,scores={EditCorpse=..-1}] run function manosaba:framework/corpse/relic/cast_relic_macro with storage relic:edit

#@s edc abs
scoreboard players operation @s EditCorpse = temp EditCorpse

#func -尸体编辑状态设置
function manosaba:framework/corpse/relic/corpse_edit_status with storage relic:edit

# #storage reset
# data remove storage relic:edit num
# data remove storage relic:edit dz
# scoreboard players reset dz EditCorpse
# scoreboard players reset const EditCorpse
# scoreboard players reset temp EditCorpse
