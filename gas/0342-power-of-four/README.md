# 342. Power of Four（GAS 版）

[LeetCode](https://leetcode.com/problems/power-of-four/)

## 思路

先判 2 的幂，再要求唯一的 1 落在偶数位。

## GAS 要点

- testl \, %edi 检查偶数位掩码。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
