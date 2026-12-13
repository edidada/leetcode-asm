# 589. N-ary Tree Preorder Traversal

递归先序遍历：先写入当前结点值，再按 `children` 顺序递归。

- 静态区：`buf589`（10000 个 dword）与计数 `n589`。
- 关键实现：`walk589` 先把 `val` 追加到缓冲区，再用 `r12d`/`rbx` 保存 `numChildren` 与 `children` 指针并循环递归。
- 边界：空树 `returnSize = 0`，返回缓冲区首地址（内容不读取）。
- 复杂度：时间 `O(n)`，空间 `O(n)`（递归深度 ≤ 树高）。