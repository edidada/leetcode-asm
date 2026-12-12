# 3178. Find the Child Who Has the Ball After K Seconds（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-child-who-has-the-ball-after-k-seconds/)

## 思路

球的移动以 `2 * (n - 1)` 秒为一个周期。取 `t = k % (2 * (n - 1))`：若 `t < n`，位置是 `t`；否则位置是 `2 * (n - 1) - t`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

