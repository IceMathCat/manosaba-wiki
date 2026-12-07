#effection
scoreboard players add @a[scores={ready=1,dead=0,MP=..99},tag=!Magic_prohibition] MP 1
#delay-recycle
execute if score manosaba:data Gaming matches 1 run schedule function manosaba:framework/players/mp/regeneration 10t