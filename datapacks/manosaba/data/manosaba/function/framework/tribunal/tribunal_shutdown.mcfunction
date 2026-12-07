#score reset
scoreboard players set manosaba:data tribunalT 0
scoreboard players set manosaba:data judging 0
scoreboard players set manosaba:data dStitleT 0
scoreboard players set manosaba:data dEtitleT 0
scoreboard players set manosaba:data jStitleT 0
scoreboard players set manosaba:data jEtitleT 0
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

#bossbar init
##审判庭组件

#讨论环节
bossbar remove discuss
bossbar add discuss [{text:"●",color:white,bold:true},{text:" 讨论环节 ",color:"#FFD622",bold:true},{text:"●",color:white,bold:true}]
bossbar set discuss players @a
bossbar set minecraft:discuss max 90
bossbar set minecraft:discuss style notched_20
bossbar set minecraft:discuss visible false


#投票时间
bossbar remove vote
bossbar add vote [{text:"●",color:white,bold:true},{text:" 投票时间 ",color:gold,bold:true},{text:"●",color:white,bold:true}]
bossbar set vote players @a
bossbar set minecraft:vote max 30
bossbar set minecraft:vote style notched_12
bossbar set minecraft:vote visible false

#初次审问
bossbar remove judge
bossbar add judge [{text:"●",color:white,bold:true},{text:" 初次审问 ",color:"#CC4337",bold:true},{text:"●",color:white,bold:true}]
bossbar set judge players @a
bossbar set minecraft:judge max 90
bossbar set minecraft:judge style notched_20
bossbar set minecraft:judge visible false

#自由辩论
bossbar remove debate
bossbar add debate [{text:"●",color:white,bold:true},{text:" 自由辩论 ",color:"#2AF4A6",bold:true},{text:"●",color:white,bold:true}]
bossbar set debate players @a
bossbar set minecraft:debate max 900
bossbar set minecraft:debate style notched_20
bossbar set minecraft:debate visible false

#自由辩论-审问
bossbar remove judge2
bossbar add judge2 "default"
bossbar set judge2 players @a
bossbar set minecraft:judge2 max 60
bossbar set minecraft:judge2 style notched_12
bossbar set minecraft:judge2 visible false

#自由辩论-梳理
bossbar remove organize
bossbar add organize "default"
bossbar set organize players @a
bossbar set minecraft:organize max 60
bossbar set minecraft:organize style notched_12
bossbar set minecraft:organize visible false

#自由辩论-推论
bossbar remove infer
bossbar add infer "default"
bossbar set infer players @a
bossbar set minecraft:infer max 60
bossbar set minecraft:infer style notched_12
bossbar set minecraft:infer visible false

#自由辩论-反驳
bossbar remove refute
bossbar add refute "default"
bossbar set refute players @a
bossbar set minecraft:refute max 60
bossbar set minecraft:refute style notched_12
bossbar set minecraft:refute visible false

#自由辩论-驳论
bossbar remove derivate
bossbar add derivate "default"
bossbar set derivate players @a
bossbar set minecraft:derivate max 60
bossbar set minecraft:derivate style notched_12
bossbar set minecraft:derivate visible false

#处刑环节
bossbar remove execute
bossbar add execute [{text:"●",color:white,bold:true},{text:" 处刑环节 ",color:"#F2012E",bold:true},{text:"●",color:white,bold:true}]
bossbar set execute players @a
bossbar set minecraft:execute max 54
bossbar set minecraft:execute style notched_20
bossbar set minecraft:execute visible false

#处刑
bossbar remove executing
bossbar add executing [{text:"●",color:white,bold:true},{text:" 处刑 ",color:"#5F0012",bold:true},{text:"●",color:white,bold:true}]
bossbar set executing players @a
bossbar set minecraft:executing max 30
bossbar set minecraft:executing style notched_12
bossbar set minecraft:executing visible false

#schedule clear
schedule clear manosaba:framework/tribunal/discuss/discuss_start
schedule clear manosaba:framework/tribunal/first_judge/judge_start
schedule clear manosaba:framework/tribunal/debate/debate_start
schedule clear manosaba:interactive_props/give/speech
schedule clear manosaba:framework/tribunal/execution/execution_start
