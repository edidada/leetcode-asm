# 171. Excel Sheet Column Number（GAS 版）

[LeetCode](https://leetcode.com/problems/excel-sheet-column-number/)

## 思路

从左到右按 26 进制累加。

## GAS 要点

- imull \, %eax, %eax 三操作数乘；subl \ 把 'A' 映射为 1。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
