
# #first tip
# execute unless score @s isTipRegen matches 1 run function manosaba:cue/tips/regen_debuff

# #mild
# execute if score @s HPRsave matches 20..30 run function damage:regens/debuffs/regen_mild
# #moderate
# execute if score @s HPRsave matches 31..40 run function damage:regens/debuffs/regen_moderate
# #severe
# execute if score @s HPRsave matches 41.. run function damage:regens/debuffs/regen_severe
