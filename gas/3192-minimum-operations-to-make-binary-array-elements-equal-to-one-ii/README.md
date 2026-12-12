# 3192. Minimum Operations to Make Binary Array Elements Equal to One II（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-binary-array-elements-equal-to-one-ii/)

## 思路

一次操作翻转一个后缀。扫描时只需维护当前后缀被翻转的奇偶性，若 `nums[i] ^ parity` 为 0，则再做一次后缀翻转。该贪心每个位置最多翻转一次，因此最优。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

