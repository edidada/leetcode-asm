# 138. Copy List with Random Pointer

不用哈希表，用「原地穿插」三步：

1. **插入副本**：对每个原节点 `o`，新建 `c` 插在它后面，`o -> c -> o.next`；
2. **接 random**：副本 `c` 的 `random` 就是「原 `random` 的副本」，即 `o.random.next`（因为副本就紧跟在原节点后面），`random` 为空则置空；
3. **拆分**：同时遍历，一条链还原原链表，另一条串联所有副本。

三步都是线性，`O(n)` 时间、`O(1)` 额外空间。节点 `calloc(1, 24)`，`val / next / random` 偏移为 0 / 8 / 16。
