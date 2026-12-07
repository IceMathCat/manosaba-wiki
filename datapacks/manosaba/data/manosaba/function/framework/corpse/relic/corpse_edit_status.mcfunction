##接收参数 $(num) $(dz)

# #debug
# tellraw @a {text:"[EDIT] corpse_edit_status run",color:red}

#corpse edc -> 1
$scoreboard players set @e[type=mannequin,tag=Corpse,scores={num=$(num)}] EditCorpse 1