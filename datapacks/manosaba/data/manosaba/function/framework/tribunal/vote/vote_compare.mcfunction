
#@r-tag(+)
tag @r[scores={ready=1,dead=0,isCompared=0}] add vote_comparing
#voteMcalc = voteM
scoreboard players operation manosaba:data voteMcalc = manosaba:data voteM
#voteMcalc与votedC作差比较
scoreboard players operation manosaba:data voteMcalc -= @a[tag=vote_comparing] votedC

# #调试信息
# tellraw @a [{selector:"@a[tag=vote_comparing]"},{text:" 得票数:"},{score:{name:"@a[tag=vote_comparing]",objective:"votedC"}},{text:"\n本次差值:"},{score:{name:"manosaba:data",objective:"voteM"}}]

#差值为负则将votedC赋值给voteM
execute if score manosaba:data voteMcalc matches ..-1 run scoreboard players operation manosaba:data voteM = @a[tag=vote_comparing] votedC

# #调试信息2
# tellraw @a [{text:"赋值操作后votemax:",color:yellow},{score:{name:"manosaba:data",objective:"voteM"}}]

#isCompared --> 1
scoreboard players set @a[tag=vote_comparing] isCompared 1
#tag (-)
tag @a remove vote_comparing
#存储最大值voteM
execute unless entity @a[scores={ready=1,dead=0,isCompared=0}] store result storage manosaba:votemax voteM int 1.0 run scoreboard players get manosaba:data voteM
#统计结束-调用result
execute unless entity @a[scores={ready=1,dead=0,isCompared=0}] run schedule function manosaba:framework/tribunal/vote/vote_result 6s
#自调用
execute if entity @a[scores={ready=1,dead=0,isCompared=0}] run schedule function manosaba:framework/tribunal/vote/vote_compare 1t




