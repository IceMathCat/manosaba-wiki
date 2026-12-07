scoreboard players set vote1 miniVoteData 0
scoreboard players set vote2 miniVoteData 0
execute as @a[scores={miniVoteTrigger=1}] run scoreboard players add vote1 miniVoteData 1
execute as @a[scores={miniVoteTrigger=2}] run scoreboard players add vote2 miniVoteData 1
execute if score vote1 miniVoteData = vote2 miniVoteData store result score minigame:data minigameNum run scoreboard players get @e[type=marker,sort=random,tag=minigame_vote,limit=1] miniVoteData
execute if score vote1 miniVoteData > vote2 miniVoteData store result score minigame:data minigameNum run scoreboard players get @e[type=marker,tag=minigame_vote_selected1,limit=1] miniVoteData
execute if score vote1 miniVoteData < vote2 miniVoteData store result score minigame:data minigameNum run scoreboard players get @e[type=marker,tag=minigame_vote_selected2,limit=1] miniVoteData
kill @e[type=marker,tag=minigame_vote]
