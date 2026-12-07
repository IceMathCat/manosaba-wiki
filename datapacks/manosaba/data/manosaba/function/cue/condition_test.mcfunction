
#线索道具动态提示
execute as @a[scores={isTipClue=0,ready=1,dead=0}] at @s if entity @e[tag=clue_tip,type=item,distance=..6] run function manosaba:cue/tips/clue_item

#尸体动态提示
execute as @a[scores={isTipCorpse=0,ready=1,dead=0}] if entity @e[tag=Corpse,type=mannequin,distance=..4] run function manosaba:cue/tips/corpse