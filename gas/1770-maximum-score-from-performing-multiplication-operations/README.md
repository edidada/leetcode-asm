# 1770. Maximum Score from Performing Multiplication Operations（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-score-from-performing-multiplication-operations/)

## 思路

区间 DP 压缩成一维：执行 i 次操作后，从左侧取了 j 个数，则右侧取了 i-j 个。

## GAS 要点

- j 从 i 递减到 0 原地更新，避免覆盖上一轮状态；答案取最终 dp 的最大值。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n*m)
- 空间：O(n)
