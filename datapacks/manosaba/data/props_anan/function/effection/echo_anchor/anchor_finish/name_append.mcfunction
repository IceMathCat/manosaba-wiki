

$data modify storage props:echo raw_names append value {"text":"$(name),","color":gray,"italic":false}


# 移除锚点 tag
$tag @s remove anchor_$(anchor_id)

$execute as @p[tag=anchor_$(anchor_id)] run function props_anan:effection/echo_anchor/anchor_finish/num_get


