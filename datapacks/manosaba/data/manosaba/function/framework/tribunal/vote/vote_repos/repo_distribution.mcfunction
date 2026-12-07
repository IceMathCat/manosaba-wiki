
#分配反馈
execute as @a[scores={ready=1,dead=0,vote=-5..-1}] run function manosaba:framework/tribunal/vote/vote_repos/repo_1t5
execute as @a[scores={ready=1,dead=0,vote=-10..-6}] run function manosaba:framework/tribunal/vote/vote_repos/repo_6t10
execute as @a[scores={ready=1,dead=0,vote=-15..-11}] run function manosaba:framework/tribunal/vote/vote_repos/repo_11t15
execute as @a[scores={ready=1,dead=0,vote=-20..-16}] run function manosaba:framework/tribunal/vote/vote_repos/repo_16t20

#改票
execute as @a[scores={ready=1,dead=0,changevote=-1}] run tellraw @s [{text:"*",color:white,italic:false},{text:" 操作成功，你现在可以重新投票！",color:green}]
execute as @a[scores={ready=1,dead=0,changevote=-1}] at @s run playsound manosaba:notice ambient @s ~ ~ ~ 0.3
execute as @a[scores={ready=1,dead=0,changevote=-1}] run scoreboard players enable @s vote
execute as @a[scores={ready=1,dead=0,changevote=-1}] run scoreboard players set @s vote 0
execute as @a[scores={ready=1,dead=0,changevote=-1}] run scoreboard players set @s changevote 0

#弃票
execute as @a[scores={ready=1,dead=0,vote=-21}] run tellraw @s [{text:"*",color:white,italic:false},{text:" 操作成功，你已弃票！",color:red}]
execute as @a[scores={ready=1,dead=0,vote=-21}] run scoreboard players enable @s changevote
execute as @a[scores={ready=1,dead=0,vote=-21}] at @s run playsound manosaba:choice ambient @s ~ ~ ~ 0.3
execute as @a[scores={ready=1,dead=0,vote=-21}] run scoreboard players set @s vote -22

#bossbar
execute store result bossbar minecraft:vote value run scoreboard players get manosaba:data voteT
execute if score manosaba:data voteT matches 21..30 run bossbar set minecraft:vote color green
execute if score manosaba:data voteT matches 11..20 run bossbar set minecraft:vote color yellow
execute if score manosaba:data voteT matches 1..10 run bossbar set minecraft:vote color red