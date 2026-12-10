# 66. Plus One（GAS 版）

[LeetCode](https://leetcode.com/problems/plus-one/)

## 思路

先复制到静态缓冲区，再从末位加一并处理连续进位。

## GAS 要点

- 全 9 时用 leal 1(%rsi), %eax 把长度加一并在最高位补 1。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
