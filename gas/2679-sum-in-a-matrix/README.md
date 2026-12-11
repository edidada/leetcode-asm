# 2679. Sum in a Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-in-a-matrix/)

## 思路

为了让每列最大值之和最小，每行按升序排序。排序后第 `c` 列的最大值就是该列所有行中的最大值，逐列取最大并累加。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m * n log n)
- 空间：O(1)（原地排序）

