# 3741. Minimum Distance Between Three Equal Elements II（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-distance-between-three-equal-elements-ii/)

## 思路

同样用 2*(k-i) 这个结论：只需对每个值看相邻的三次出现。维护每个值最近两次出现的位置，第三次出现时用 2*(当前位置 - 更早那次) 更新答案，整体 O(n)。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
