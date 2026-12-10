# 1793. Maximum Score of a Good Subarray（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-score-of-a-good-subarray/)

## 思路

最优子数组一定包含下标 k，从 [k,k] 起每次纳入左右较大的一侧，维护区间最小值与分数。

## GAS 要点

- 分数为最小值乘区间长度；一侧到底后只向另一侧扩展。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
