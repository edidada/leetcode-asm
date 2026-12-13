# 429. N-ary Tree Level Order Traversal

两遍 DFS：第一遍统计每层结点数并求最大深度，算出各层在连续缓冲区中的前缀偏移；第二遍按层把值写入缓冲区；最后一次性 `malloc` 指针数组与列宽数组。

- 静态区：`cnt429`/`off429`/`cur429` 各 512 个 dword（深度上限），`pool429` 指向单块结果缓冲区。
- 关键实现：`lvl_count` 累加层计数并更新 `maxD429`；`lvl_fill` 用 `off+cur` 定位写入位置；结果指针数组各元素指向同一块 `pool429` 的不同偏移（LeetCode 允许）。
- 边界：空树返回 `returnSize = 0`；单结点返回 `[[val]]`。
- 复杂度：时间 `O(n)`，空间 `O(n)`。