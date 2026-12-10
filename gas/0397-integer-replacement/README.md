# 397. Integer Replacement（GAS 版）

[LeetCode](https://leetcode.com/problems/integer-replacement/)

## 思路

贪心位运算：偶数除 2；奇数在 n%4==1（或 n==3）时减一，否则加一。

## GAS 要点

- 用 64 位寄存器做 +1，避免 INT_MAX 溢出。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
