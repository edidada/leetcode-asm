# 9. Palindrome Number（GAS 版）

[LeetCode](https://leetcode.com/problems/palindrome-number/)

## 思路

负数直接判否；非负数反转后与原值比较。

## GAS 要点

- divq 之前用 xorl %edx, %edx 清零高位，sete + movzbl 生成 bool 返回值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log x)
- 空间：O(1)
