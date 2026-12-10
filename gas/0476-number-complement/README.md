# 476. Number Complement（GAS 版）

[LeetCode](https://leetcode.com/problems/number-complement/)

## 思路

构造与 num 位数相同的全 1 掩码后异或。

## GAS 要点

- bsrl 求最高有效位下标，shll %cl 得到掩码。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
