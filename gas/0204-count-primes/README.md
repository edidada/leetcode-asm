# 204. Count Primes（GAS 版）

[LeetCode](https://leetcode.com/problems/count-primes/)

## 思路

埃氏筛标记 2 起所有倍数，最后统计未标记个数。

## GAS 要点

- 筛表放在 5MB 的 .bss 中，movb \ 标记合数。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n log log n)
- 空间：O(n)
