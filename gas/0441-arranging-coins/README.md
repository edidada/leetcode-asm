# 441. Arranging Coins（GAS 版）

[LeetCode](https://leetcode.com/problems/arranging-coins/)

## 思路

二分最大的 k 使 k*(k+1)/2 <= n。

## GAS 要点

- 乘积与折半都在 64 位下完成，避免溢出。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
