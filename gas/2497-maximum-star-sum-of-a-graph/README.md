# 2497. Maximum Star Sum of a Graph（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-star-sum-of-a-graph/)

## 思路

对每个节点分别计算以它为中心的星和。由于负值邻居只会让星和变小，只需考虑
正值邻居，并从中取至多 `k` 个最大的。

实现上使用邻接表，并在每个中心节点处用一个大小为 `k` 的小根堆筛选最大的
正值邻居；最后加上中心节点自身的值，更新全局答案。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m log k)
- 空间：O(n + m)

