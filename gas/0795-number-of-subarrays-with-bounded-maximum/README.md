# 795. Number of Subarrays with Bounded Maximum（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-subarrays-with-bounded-maximum/)

## 思路

枚举左端点并向右扫描，维护区间最大值。最大值落在 `[left, right]` 就计数；超过 `right` 时后面的区间都不合法，可以直接跳出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

