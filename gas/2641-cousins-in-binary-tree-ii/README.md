# 2641. Cousins in Binary Tree II（GAS 版）

[LeetCode](https://leetcode.com/problems/cousins-in-binary-tree-ii/)

## 思路

按层 BFS。堂兄弟不包含兄弟结点，因此对当前层每个结点：

1. 先求出下一层所有孩子的总和 `next_total`；
2. 再对每个结点求其两个孩子之和 `sib_sum`；
3. 孩子的新值为 `next_total - sib_sum`。

根结点没有堂兄弟，置为 0。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

