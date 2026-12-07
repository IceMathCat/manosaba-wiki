
#装置值重置
data remove storage manosaba:ex_equip equip
#随机装置-score
execute if score manosaba:data ex_debug matches 0 store result score manosaba:data executeEquip run random value 1..10
#调试->设定为调试值
execute if score manosaba:data ex_debug matches 1.. store result storage manosaba:ex_equip equip int 1.0 run scoreboard players get manosaba:data ex_debug
#非调试->正常赋值
execute if score manosaba:data ex_debug matches 0 store result storage manosaba:ex_equip equip int 1.0 run scoreboard players get manosaba:data executeEquip