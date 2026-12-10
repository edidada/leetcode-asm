# 258. Add Digits（GAS 版）

[LeetCode](https://leetcode.com/problems/add-digits/)

## 思路

数根公式：num == 0 ? 0 : 1 + (num - 1) % 9。

## GAS 要点

- divl 求余后用 leal 1(%rdx), %eax 回填结果。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
