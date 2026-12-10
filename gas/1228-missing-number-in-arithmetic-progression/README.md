# 1228. Missing Number In Arithmetic Progression（GAS 版）

[LeetCode](https://leetcode.com/problems/missing-number-in-arithmetic-progression/)

## 思路

缺失值在数列内部，最小值和最大值就是完整等差数列的首末项，用完整和减去实际和即可。

## GAS 要点

- 用 imulq 做 64 位乘法，sarq 除以 2，避免中间结果溢出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
