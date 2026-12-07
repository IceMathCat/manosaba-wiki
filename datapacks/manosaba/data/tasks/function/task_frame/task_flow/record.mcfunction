#参数:task_count num
$data modify storage game:player.$(num) task append value {"text":"任务$(task_count):",color:yellow}
$data modify storage game:player.$(num) task append from storage task:data message
