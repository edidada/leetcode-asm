# 2006. Count Number of Pairs With Absolute Difference K（GAS 版）

[LeetCode](https://leetcode.com/problems/count-number-of-pairs-with-absolute-difference-k/)

## 思路

枚举 i 小于 j，统计差的绝对值等于 k 的数对。

## GAS 要点

- 差值取绝对值后与 k 比较，命中即累加。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)
