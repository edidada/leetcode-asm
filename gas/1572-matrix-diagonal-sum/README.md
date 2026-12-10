# 1572. Matrix Diagonal Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/matrix-diagonal-sum/)

## 思路

累加主对角线与副对角线，奇数阶时减去被重复计算的中心元素。

## GAS 要点

- 副对角线列下标为 n-1-i；中心元素在 n/2 处单独扣减。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
