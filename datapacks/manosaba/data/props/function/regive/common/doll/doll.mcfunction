execute store result storage manosaba:doll num int 1 run scoreboard players get @s Doll
scoreboard players set @s Doll 0
function props_tiroaw:asks/common/umbrella_protection/doll with storage manosaba:doll
execute unless function props:regive/common/doll/clear_doll run return fail
function props:regive/common/doll/get_name with storage manosaba:doll
