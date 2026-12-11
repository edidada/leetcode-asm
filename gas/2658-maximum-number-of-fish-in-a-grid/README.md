# 2658. Maximum Number of Fish in a Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-fish-in-a-grid/)

## 思路

遍历每个格子，遇到有鱼的格子就用显式栈做 DFS 洪水填充：累加鱼数并清零已访问格子，同时把上下左右的相邻水域压栈。每块连通水域的鱼数和取最大值。位置编码为 `r * 1024 + c`，避免除法。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m * n)
- 空间：O(m * n)

