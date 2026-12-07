

##接收参数 $(murder) -谋杀者UUID
 
#change uuid to num
$scoreboard players operation @s beKilledBy = @a[nbt={UUID:$(murder)}] num

#storage clear
data remove storage player:dead murder