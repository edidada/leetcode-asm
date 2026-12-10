# 1480. Running Sum of 1d Array（GAS 版）

[LeetCode](https://leetcode.com/problems/running-sum-of-1d-array/)

## 思路

原地计算前缀和并返回原数组。

## GAS 要点

- 先在首元素初始化累加器，再从下标 1 开始写回数组。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
