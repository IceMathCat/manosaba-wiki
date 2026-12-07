scoreboard players set @s ScrollRound 0

tellraw @s {text:"恭喜通关~",color:"#7DE5FC",italic:true,bold:true}
tellraw @s {text:"临行之前再给你一点小小的奖励吧✨",color:"#7DE5FC",italic:true,bold:true}

tp 476 17 439

particle minecraft:end_rod 476 17.5 439 0.1 0.1 0.1 0.15 3
particle minecraft:fishing 476 17.5 439 0.2 0.2 0.2 0.1 60
playsound minecraft:block.beacon.activate master @a 476 17 439
playsound minecraft:entity.player.levelup master @s 476 17 439

function props:give/common/conch/conch
