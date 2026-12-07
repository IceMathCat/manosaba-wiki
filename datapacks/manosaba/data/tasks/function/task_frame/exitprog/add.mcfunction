$scoreboard players set #task:frame exitProg $(value)
scoreboard players operation #task:frame exitProg *= #task:frame exit_factor
scoreboard players set #task:frame exit_compute 10
scoreboard players operation #task:frame exitProg /= #task:frame exit_compute
scoreboard players operation manosaba:data exitProg += #task:frame exitProg

#talent
execute if score #task:frame exitProg matches 0.. run return run tellraw @a[scores={dead=0,ready=1,TalentSort=16}] [{text:"越狱进度更新:",color:"#87CEFA"},{"text":"+",color:green},{score:{objective:exitProg,name:"#task:frame"},color:green},{"text":" 当前总进度:",color:"#87CEFA"},{score:{objective:exitProg,name:"manosaba:data"},color:white}]
tellraw @a[scores={dead=0,ready=1,TalentSort=16}] [{text:"越狱进度更新:",color:"#87CEFA"},{score:{objective:exitProg,name:"#task:frame"},color:red},{"text":" 当前总进度:",color:"#87CEFA"},{score:{objective:exitProg,name:"manosaba:data"},color:white}]