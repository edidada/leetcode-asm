# 557. Reverse Words in a String III（GAS 版）

[LeetCode](https://leetcode.com/problems/reverse-words-in-a-string-iii/)

## 思路

定位每个单词区间后原地反转。

## GAS 要点

- leal -1(%rdx), %r8d 求单词末字符下标。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
