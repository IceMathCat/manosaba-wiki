advancement revoke @s only props_rain:parry_break
playsound item.totem.use master @s
tellraw @s {text:"由于一次性抵挡了过多的伤害，你的盾牌不堪重负，损坏了……",color:"red",bold:false,italic:false}
execute if items entity @s weapon.mainhand white_stained_glass[item_model="manosaba:parry"] run item replace entity @s weapon.mainhand with air
execute if items entity @s weapon.offhand white_stained_glass[item_model="manosaba:parry"] run item replace entity @s weapon.offhand with air