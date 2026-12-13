# 440. K-th Smallest in Lexicographical Order

字典序即十叉树先序遍历。从 1 开始按前缀游走：先数当前前缀子树结点数 `steps(prefix, prefix+1)`，够则下降一层（`prefix *= 10`），否则在本层右移（`prefix += 1`），`k` 同步递减。

- 静态区：无。
- 关键实现：`count_steps` 按层累加 `min(n+1, next) - cur`，每层 `cur *= 10`、`next *= 10`；主循环当 `k == 1` 时返回当前前缀。
- 边界：`n = 1`、`k = 1`；`k = n` 时落在最大字典序数。
- 复杂度：时间 `O((log n)^2)`，空间 `O(1)`。