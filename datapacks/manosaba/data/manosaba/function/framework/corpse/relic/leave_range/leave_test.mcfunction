##接收参数 entity @s(Corpse)

# #debug
# say "testing"

#出范围检测
$execute at @s unless entity @a[scores={EditCorpse=$(CustomName)},distance=..2] run scoreboard players set @s EditCorpse 0
$execute as @a[scores={EditCorpse=$(CustomName)}] at @s unless entity @n[type=mannequin,tag=Corpse,scores={num=$(CustomName)},distance=..2] run function manosaba:framework/corpse/relic/leave_range/leave_clear


