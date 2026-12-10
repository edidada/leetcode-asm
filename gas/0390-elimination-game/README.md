# 390. Elimination Game（GAS 版）

[LeetCode](https://leetcode.com/problems/elimination-game/)

## 思路

递推 f(n) = 2 * (1 + n/2 - f(n/2))。

## GAS 要点

- shrl \ 求 n/2，递归返回后 shll \ 复原。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(log n)
