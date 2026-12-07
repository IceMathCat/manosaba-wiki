#decrements
scoreboard players remove @a[scores={ready=1,dead=0,cd2=1..998}] cd2 1
#delay-recycle
schedule function manosaba:framework/players/cd2/minus 1s