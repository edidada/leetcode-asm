# 189. Rotate Array（GAS 版）

[LeetCode](https://leetcode.com/problems/rotate-array/)

## 思路

三次反转：整体、前 k、后 n-k，k 先对 n 取模。

## GAS 要点

- 内部 .Lrev_range 反转半开区间 [esi, edx)。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
