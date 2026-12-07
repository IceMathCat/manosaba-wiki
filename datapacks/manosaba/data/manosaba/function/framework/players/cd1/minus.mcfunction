#decrements
scoreboard players remove @a[scores={ready=1,dead=0,cd1=1..}] cd1 1
#delay-recycle
schedule function manosaba:framework/players/cd1/minus 1s