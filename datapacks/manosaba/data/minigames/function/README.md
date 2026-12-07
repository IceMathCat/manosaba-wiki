# 小游戏模块架构

小游戏模块由死亡后的玩家回到大厅后开启，游戏场地暂定为体育馆，小游戏为全局性的，仅能同时进行一场小游戏，因此小游戏的设计需要考虑少人&多人所有情况兼容的玩法

## 结构简述
小游戏模块的积分榜数据统一使用虚拟玩家 **minigame:data** 进行存储

参与小游戏的玩家 Playing 分数为 2 *（通过 @a[scores={Playing=2}] 选择器选择）*

1. *minigame_start*(已有minigameNum) -> 
2. *minigame_start_macro*(根据minigameNum调用对应游戏开始进程) -> 
3. *mini%N/game_start*(%N∈[1,+∞]) -> 
4. *mini%N/game_progress* (对应游戏进程)-> 
5. *mini%N/game_end* (对应游戏结束)

## 注意事项
1. 小游戏进程所占用的性能必须小，非必要不使用@e选择器，以免加重运行负担
2. 小游戏进行状态为 *miniGaming* <bool> 0 -未在进行  1 -进行中
2. 参与小游戏玩家的固有状态为 *Playing=2* ，淘汰状态为 *miniFailed* <bool> 0 -存活  1 -淘汰