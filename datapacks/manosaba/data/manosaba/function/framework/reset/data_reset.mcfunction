

#score
scoreboard players add manosaba:data needAdmin 0
scoreboard players set manosaba:data logNum 0
scoreboard players set manosaba:data day 0
scoreboard players set manosaba:data Gaming 0
scoreboard players set manosaba:data nightT 0
scoreboard players set manosaba:data day_display 0
scoreboard players set manosaba:data start_displayT 0
scoreboard players set manosaba:data judgeT 0
scoreboard players set manosaba:data exitProg 0
scoreboard players set manosaba:data alive 0
scoreboard players set manosaba:data tribunalT 0
scoreboard players set manosaba:data surveyT 0
scoreboard players set manosaba:data case 0
scoreboard players set manosaba:data deadMT 0
scoreboard players set manosaba:data judging 0
scoreboard players set manosaba:data discussT 1
scoreboard players set manosaba:data dStitleT 0
scoreboard players set manosaba:data dEtitleT 0
scoreboard players set manosaba:data jStitleT 0
scoreboard players set manosaba:data jEtitleT 0
scoreboard players set manosaba:data discoverT 0
scoreboard players set manosaba:data voteM 0
scoreboard players set manosaba:data voteT 0
scoreboard players set manosaba:data anaNum 0
scoreboard players set manosaba:data discussT 0
scoreboard players set manosaba:data debateT 0
scoreboard players set manosaba:data executeEquip 0
scoreboard players set manosaba:data isExecuting 0
scoreboard players set manosaba:data executeT 0
scoreboard players set manosaba:data derivateT 0
scoreboard players set manosaba:data refuteT 0
scoreboard players set manosaba:data organizeT 0
scoreboard players set manosaba:data inferT 0
scoreboard players set manosaba:data rStitleT 0
scoreboard players set manosaba:data rEtitleT 0
scoreboard players set manosaba:data finalvote 0
scoreboard players set manosaba:data canSkip 0
scoreboard players set manosaba:data defaultT 0
scoreboard players set manosaba:data executingT 0
scoreboard players add manosaba:data ex_debug 0
scoreboard players add manosaba:data ex_eq 0
scoreboard players set manosaba:data canSpeech 0
##任务
scoreboard players set manosaba:data GTaskJ 0
scoreboard players set manosaba:data isTasking 0
scoreboard players set manosaba:data taskT 0
scoreboard players set manosaba:data taskC 0
scoreboard players set manosaba:data taskNum 0
scoreboard players set manosaba:data taskType 0
execute unless score manosaba:data dwitchProgMulti matches 1..3 run scoreboard players set manosaba:data dwitchProgMulti 1 

function tasks:back_prison/door_operation/close_door

##weapon
function manosaba:weapon/data_reset

#inv_Cast
fill 1000 42 1000 1000 42 1019 air
fill 1000 42 1000 1000 42 1019 barrel[facing=up] replace

#storage
data remove storage manosaba:votemax voteM
data remove storage manosaba:ex_equip equip
data remove storage manosaba:punish HP

#tickingarea
function manosaba:game/tickingarea/all_unload
function manosaba:game/tickingarea/prison_forceload