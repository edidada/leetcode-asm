# 434. Number of Segments in a String（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-segments-in-a-string/)

## 思路

统计从空格进入非空格区域的次数，首字符单独处理。

## GAS 要点

- cmpb \, -1(%rdi,%rcx) 检查前一个字符是否为空格。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
