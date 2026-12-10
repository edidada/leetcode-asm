# 1877. Minimize Maximum Pair Sum in Array（GAS 版）

[LeetCode](https://leetcode.com/problems/minimize-maximum-pair-sum-in-array/)

## 思路

排序后最小与最大配对、次小与次大配对，配对和的最大值即为答案。

## GAS 要点

- 只需枚举前一半下标；排序用手写堆排序。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)
