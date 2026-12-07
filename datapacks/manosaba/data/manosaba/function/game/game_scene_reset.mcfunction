
##场景清理
#掉落物
kill @e[type=item]
#尸体
kill @e[type=mannequin,tag=Corpse]
kill @e[type=interaction,tag=Corpse]
#清理血迹
function clues:clue_reset