$summon mannequin ~ ~0.1 ~ {\
    profile:{id:$(UUID)},\
    attributes:[{id:scale,base:$(scale)f},{id:max_health,base:1024}],\
    Rotation:$(Rotation),\
    Silent:true,\
    Tags: ["uninitialized","body_mark"],\
    active_effects:$(active_effects),\
}
scoreboard players operation @n[tag=uninitialized,tag=body_mark] num = @s num

tag @s add item_transfer
execute as @n[tag=uninitialized,tag=body_mark] at @s run function api:oob/enter/item_transfer

tag @n[tag=uninitialized,tag=body_mark] remove uninitialized