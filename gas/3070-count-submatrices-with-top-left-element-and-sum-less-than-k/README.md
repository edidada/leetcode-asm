# 3070. Count Submatrices with Top-Left Element and Sum Less Than k（GAS 版）

[LeetCode](https://leetcode.com/problems/count-submatrices-with-top-left-element-and-sum-less-than-k/)

## 思路

所有待统计的子矩阵左上角都固定在 (0,0)，所以它们的和就是二维前缀和。逐格递推 `pre[i+1][j+1] = grid[i][j] + pre[i][j+1] + pre[i+1][j] - pre[i][j]`，顺带统计不超过 k 的个数。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 常量乘法用三操作数 imulq，省掉额外寄存器。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * m)
- 空间：O(n * m)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.

