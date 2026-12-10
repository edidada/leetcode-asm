# 11. Container With Most Water（GAS 版）

[LeetCode](https://leetcode.com/problems/container-with-most-water/)

## 思路

双指针从两端向中间收缩，每次移动较短的一侧。

## GAS 要点

- AT&T 中 cmovg 的源在前、目的在后：cmovg %r9d, %r10d 取较小值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
