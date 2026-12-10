# 1784. Check if Binary String Has at Most One Segment of Ones（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-binary-string-has-at-most-one-segment-of-ones/)

## 思路

统计连续 1 的段数（从 0 跳到 1 的次数），不超过 1 即为真。

## GAS 要点

- 用一个标志跟踪当前是否处于 1 的段中，避免重复计数。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
