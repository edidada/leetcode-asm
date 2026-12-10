# 908. Smallest Range I（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-range-i/)

## 思路

答案为 max(0, (max - min) - 2k)。

## GAS 要点

- 一趟扫描同时维护 min/max，最后与 0 取大。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
