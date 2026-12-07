$tp @s $(posX) $(posY) $(posZ)
$data modify entity @s transformation.scale.[2] set value $(length)
$rotate @s facing $(r_posX) $(r_posY) $(r_posZ)
$say $(r_posX) $(r_posY) $(r_posZ)