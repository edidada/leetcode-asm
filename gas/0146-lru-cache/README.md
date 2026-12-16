# 146. LRU Cache

结构体 `{ int *key; int *val; int *prev; int *next; int *map; int cap; int used; }`，节点 0 为哨兵：`next[0]` 是最近使用（队首），`prev[0]` 是最久未用（队尾）。

- `map[key]` 直接给节点下标（key 0..10000，初值 -1）；
- `get`：命中则摘除节点并重新挂到队首，返回值；
- `put`：命中则改值并移到队首；未命中且未满则用新节点，已满则淘汰队尾节点复用其下标。

复杂度：`get` / `put` 均 O(1)。
