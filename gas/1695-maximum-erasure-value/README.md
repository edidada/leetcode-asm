# 1695. Maximum Erasure Value（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-erasure-value/)

## 思路

滑动窗口加最后出现位置：窗口内始终无重复，右端扩张遇重复时移动左端。

## GAS 要点

- last 表存下标加一以便用 0 表示未出现；窗口和随出入同步增减。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(V)
