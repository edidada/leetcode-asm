# 205. Isomorphic Strings（GAS 版）

[LeetCode](https://leetcode.com/problems/isomorphic-strings/)

## 思路

双向映射表：s 的字符只能固定映射到 t 的同一字符，反之亦然。

## GAS 要点

- 两张 256 字节 .bss 表，movzbl 取字符后按下标查表。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
