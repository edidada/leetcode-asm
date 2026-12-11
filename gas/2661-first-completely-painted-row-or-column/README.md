# 2661. First Completely Painted Row or Column（GAS 版）

[LeetCode](https://leetcode.com/problems/first-completely-painted-row-or-column/)

## 思路

先建立「值 -> 位置」映射，位置编码为 `r * cols + c`。再维护每行、每列的已涂色计数，按 `arr` 顺序涂色；某行计数达到列数或某列计数达到行数时，当前下标即为答案。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m * n + arrSize)
- 空间：O(m * n)

