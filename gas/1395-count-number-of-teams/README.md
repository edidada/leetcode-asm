# 1395. Count Number of Teams（GAS 版）

[LeetCode](https://leetcode.com/problems/count-number-of-teams/)

## 思路

枚举所有 i 小于 j 小于 k 的三元组，统计严格递增或严格递减的组合数。

## GAS 要点

- 三重循环全部用寄存器计数，内层先判增再判减，命中即累加。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^3)
- 空间：O(1)
