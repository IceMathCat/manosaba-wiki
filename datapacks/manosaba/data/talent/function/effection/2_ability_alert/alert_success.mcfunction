tellraw @s {text:"“有人正注视着你……”",color:red,bold:true}
playsound block.conduit.deactivate master @s ~ ~ ~
effect give @s speed 1 4 true
scoreboard players set @s alert_cd 15
scoreboard players set @s alert_test 0