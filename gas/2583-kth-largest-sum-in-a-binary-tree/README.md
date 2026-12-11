# 2583. Kth Largest Sum in a Binary Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/kth-largest-sum-in-a-binary-tree/)

## 思路

用队列做 BFS，按层遍历二叉树并累加每层节点值，得到所有层和。

把层和升序排序后，第 `k` 大的层和就是 `sums[层数 - k]`；若层数不足 `k`，返回 `-1`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + L log L)，L 为层数
- 空间：O(n)

