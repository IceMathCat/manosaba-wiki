execute store result score @s general_random run random value 1..4

execute if score @s general_random matches 1 run return run tellraw @s {text:"*  略有失眠，伤情没有好转...",color:yellow}

execute if score @s general_random matches 2 run tellraw @s {text:"*  彻夜难眠，伤情随之恶化...",color:gold}
execute if score @s general_random matches 2 run return run function props_tiroaw:api/health_operation/data_get {"data":-2}

execute if score @s general_random matches 3 run tellraw @s {text:"*  昨夜如常，伤情稍有好转...",color:dark_green}

execute if score @s general_random matches 4 run tellraw @s {text:"*  昨夜安眠，伤情大幅好转...",color:green}

execute if score @s health_operation matches -3.. run scoreboard players set @s health_operation 0
execute if score @s health_operation matches 0 run return run function props_tiroaw:api/health_operation/data_get {"data":0}

execute if score @s general_random matches 3 run return run function props_tiroaw:api/health_operation/data_get {"data":2}

execute if score @s general_random matches 4 run return run function props_tiroaw:api/health_operation/data_get {"data":4}