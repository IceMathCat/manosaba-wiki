##接收参数 $(sort) $(num)

#magicb
$execute if entity @s[scores={magic2=0}] run function magics:magic_give/$(sort)/magic$(sort)_unlock_give
$execute if entity @s[scores={magic2=1}] run function magics:magic_give/$(sort)/magic$(sort)b_give
#magica
$function magics:magic_give/$(sort)/magic$(sort)a_give