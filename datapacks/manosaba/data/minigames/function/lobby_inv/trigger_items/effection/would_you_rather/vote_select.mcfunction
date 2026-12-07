#清除旧实体
kill @e[type=marker,tag=minigame_vote]
#生成临时实体
summon marker 0 0 0 {CustomName:{"text":"掘战游戏","color":"#ffb1b1","bold":true},Tags:["minigame_vote","vote2","minigame_vote_unsigned"]}
summon marker 0 0 0 {CustomName:{"text":"描边射手","color":"#5f4d33","bold":true},Tags:["minigame_vote","vote3","minigame_vote_unsigned"]}
summon marker 0 0 0 {CustomName:{"text":"F-78固定桨歼击船","color":"#0084ff","bold":true},Tags:["minigame_vote","vote4","minigame_vote_unsigned"]}
summon marker 0 0 0 {CustomName:{"text":"末影掘战","color":"#a200ff","bold":true},Tags:["minigame_vote","vote5","minigame_vote_unsigned"]}

#计分
scoreboard players set @e[type=marker,tag=vote2] miniVoteData 2
scoreboard players set @e[type=marker,tag=vote3] miniVoteData 3
scoreboard players set @e[type=marker,tag=vote4] miniVoteData 4
scoreboard players set @e[type=marker,tag=vote5] miniVoteData 5
#选择临时实体
execute as @e[type=marker,tag=minigame_vote_unsigned,limit=1,sort=random] run function minigames:lobby_inv/trigger_items/effection/would_you_rather/vote_entity_modify {vote_option:1}
execute as @e[type=marker,tag=minigame_vote_unsigned,limit=1,sort=random] run function minigames:lobby_inv/trigger_items/effection/would_you_rather/vote_entity_modify {vote_option:2}
kill @e[type=marker,tag=minigame_vote_unsigned]

