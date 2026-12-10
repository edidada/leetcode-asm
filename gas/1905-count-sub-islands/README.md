# 1905. Count Sub Islands（GAS 版）

[LeetCode](https://leetcode.com/problems/count-sub-islands/)

## 思路

遍历 grid2 的每个岛屿，用显式栈做 DFS，若岛屿所有格子在 grid1 中也是陆地则该岛为子岛。

## GAS 要点

- 访问标记与栈都用静态数组；行列编码为 r*cols+c，出栈时用除法还原行列。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(m*n)
