#say true
$execute as @p[scores={num=$(num)},distance=..3] run function props_tiroaw:give/unique/prison_warden/activatied_prison_warden
kill @s
return 0