# 2735. Collecting Chocolates（GAS 版）

[LeetCode](https://leetcode.com/problems/collecting-chocolates/)

## 思路

旋转 `j` 次后，第 `i` 个位置能取到 `nums[i], nums[i+1], ..., nums[i+j]`（下标循环）中的最小值，总代价为 `j * x + Σ cur[i]`。

从小到大枚举 `j`（最多 `n-1` 次即可覆盖所有不同状态），每次把 `cur[i]` 与 `nums[(i+j) % n]` 取小，并重算总和取最优。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
