# 415. Add Strings（GAS 版）

[LeetCode](https://leetcode.com/problems/add-strings/)

## 思路

从末尾逐位相加并传递进位，写入静态缓冲区后反转。

## GAS 要点

- divl 同时得到新进位与当前位，addb \ 转成字符。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n+m)
- 空间：O(n+m)
