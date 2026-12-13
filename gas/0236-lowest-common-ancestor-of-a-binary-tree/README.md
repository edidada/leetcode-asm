# 236. Lowest Common Ancestor of a Binary Tree

后序递归：若当前结点为空或等于 `p`/`q` 直接返回；左右子树返回均非空则当前结点即 LCA，否则返回非空的那一侧。

- 静态区：无。
- 关键实现：`lca236(node, p, q)` 递归，返回值用 `rax`；每层 `push rbx/r12/r13` 保证 `call` 前 16 字节对齐（入口 3 次 push 后仍需 `sub rsp, 8` 调整）。
- 边界：`p` 是 `q` 的祖先时返回 `p`；单结点树返回自身。
- 复杂度：时间 `O(n)`，空间 `O(h)` 递归栈。