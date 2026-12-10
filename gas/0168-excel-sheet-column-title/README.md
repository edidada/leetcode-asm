# 168. Excel Sheet Column Title（GAS 版）

[LeetCode](https://leetcode.com/problems/excel-sheet-column-title/)

## 思路

反复 (n-1) % 26 取字母，逆序写入缓冲区。

## GAS 要点

- divl 同时得到商与余数，addl \ 转成 'A' 起始字符。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
