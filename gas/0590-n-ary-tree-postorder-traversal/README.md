# 590. N-ary Tree Postorder Traversal

递归后序遍历：先递归全部 `children`，最后写入本结点值。

- 静态区：`buf590`（10000 个 dword）与计数 `n590`。
- 关键实现：`walk590` 先把 `val` 存入 `r14d`，避免递归调用覆盖；循环结束后再追加到缓冲区。
- 边界：空树 `returnSize = 0`。
- 复杂度：时间 `O(n)`，空间 `O(n)`。