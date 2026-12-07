

effect give @s resistance 30 0 false
scoreboard players add @s PainkillerAddictionTimer 500
scoreboard players remove @s dwitchProg 2
execute if score @s PainkillerAddictionTimer matches 1000..1399 run scoreboard players remove @s dwitchProg 30
execute if score @s PainkillerAddictionTimer matches 1000.. run function props_tiroaw:api/health_operation/data_get {"data":-1}
execute if score @s PainkillerAddictionTimer matches 1500.. run effect give @s darkness 50 0 true
execute if score @s PainkillerAddictionTimer matches 1500.. run damage @s 3 in_wall
execute if score @s PainkillerAddictionTimer matches 1900.. run damage @s 6 in_wall
execute if score @s PainkillerAddictionTimer matches 2400.. run damage @s 12 in_wall
execute if score @s PainkillerAddictionTimer matches 2700.. run kill @s
execute if score @s PainkillerAddictionTimer matches 1000.. run scoreboard players set @s PainkillerAddictionBoolean 1
execute if score @s PainkillerAddictionTimer matches 1000.. run playsound minecraft:entity.villager.yes player @s ~ ~ ~ 1 0

advancement revoke @s only props_skadi:painkiller
playsound minecraft:entity.villager.yes player @s ~ ~ ~ 1 2
playsound minecraft:entity.player.burp player @s ~ ~ ~ 1 2

function clues:api/broken_item/broken_summon {\
        name:"空药瓶",\
        color:"green",\
        desc:[{"text":"似乎是医务室止痛药的药瓶，里面的止痛药已经吃完了",color:"white",italic:false,bold:false}],\
        item_model:"minecraft:glass_bottle",\
    }


#manosaba:empty_painkiller_bottle