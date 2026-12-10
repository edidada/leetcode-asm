# 67. Add Binary（GAS 版）

[LeetCode](https://leetcode.com/problems/add-binary/)

## 思路

低位对齐逐位相加，从缓冲区尾部倒着写结果字符串。

## GAS 要点

- decq %r9 后 movb %dl, (%r9) 逆向构造字符串；divl %ecx 同时得到新进位与当前位。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(max(m,n))
- 空间：O(m+n)
