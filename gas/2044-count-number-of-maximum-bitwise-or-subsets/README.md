# 2044. Count Number of Maximum Bitwise-OR Subsets（GAS 版）

[LeetCode](https://leetcode.com/problems/count-number-of-maximum-bitwise-or-subsets/)

## 思路

先求全部元素的或作为目标值，再枚举所有非空子集统计达到该值的个数。

## GAS 要点

- 用位掩码枚举 1 到 (1<<n)-1，btl 判断每个元素是否入选。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(2^n * n)
- 空间：O(1)
