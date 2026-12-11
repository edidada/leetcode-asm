# 2769. Find the Maximum Achievable Number（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-maximum-achievable-number/)

## 思路

每次操作可以同时把 `x` 增大 1、把 `num` 减小 1，差距每次缩小 2。操作 t 次后 `x` 最多比初始 `num` 大 `2t`，所以答案为 `num + 2t`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

