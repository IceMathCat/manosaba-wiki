#递归解除
schedule clear minigames:mini2/main/mode_select/game2_loot_spawn
schedule clear minigames:mini2/main/mode_select/game2_block_disappear
schedule clear minigames:mini2/main/mode_select/game3_bedrock_shovel

##global
#init
function minigames:score_init
#reset
function minigames:minigame_reset

##local
#init
function minigames:mini2/init/score_init
#reset
function minigames:mini2/init/reset
#player tele back
tp @a[scores={Playing=2}] -7 0 -198 0 0
#player reset
#execute as @a[scores={Playing=2}] run function minigames:mini1/init/player_reset
#clear
#clear @a[scores={Playing=2}]
#playing reset
scoreboard players set @a[scores={Playing=2}] Playing 0