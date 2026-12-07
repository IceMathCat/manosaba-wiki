##接收参数 $(cd1) $(cd1d) $(dmp1) $(magicsort)

#MP check
$scoreboard players remove @s dMP $(dmp1)

scoreboard players operation @s MP += @s dMP

$execute if score @s MP matches ..-1 run return run function magic:api/ask/magic_a/mp_insufficient {dmp1:$(dmp1)}

scoreboard players operation @s MP -= @s dMP

#CD cast
$scoreboard players set @s cd1 $(cd1)
$scoreboard players set @s cd1d $(cd1d)

#magic effect cast
$function magic:effection/$(magicsort)/a/magic$(magicsort)a_main