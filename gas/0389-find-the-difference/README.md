# 389. Find the Difference（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-difference/)

## 思路

两个字符串所有字符异或，剩下的就是多出来的字符。

## GAS 要点

- xorb 直接对字节异或，结果留在 al。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
