# 2947. Count Beautiful Substrings I（GAS 版）

[LeetCode](https://leetcode.com/problems/count-beautiful-substrings-i/)

## 思路

枚举左右端点，滑动维护元音数 v 与辅音数 c；当 `v == c` 且 `v * c % k == 0` 时计数加一。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
