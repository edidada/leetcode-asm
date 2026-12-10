# 89. Gray Code（GAS 版）

[LeetCode](https://leetcode.com/problems/gray-code/)

## 思路

第 i 项为 i ^ (i >> 1)，共 2^n 项。

## GAS 要点

- shll $1, %r9d 累乘出 2^n；xorl %r11d, %eax 得到格雷码。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(2^n)
- 空间：O(2^n)
