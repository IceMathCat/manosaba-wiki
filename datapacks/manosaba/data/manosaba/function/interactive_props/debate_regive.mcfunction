#score reset
scoreboard players set @a speeched 0
scoreboard players set @a interrupted 0

#speech regive
execute as @a[tag=speech_regive] run function manosaba:interactive_props/give/speech
#tag (-)
tag @a remove speech_regive 