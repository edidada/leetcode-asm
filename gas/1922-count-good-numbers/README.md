# 1922. Count Good Numbers（GAS 版）

[LeetCode](https://leetcode.com/problems/count-good-numbers/)

## 思路

偶数位 5 种选择、奇数位 4 种选择，答案为 5^ceil(n/2) 乘 4^floor(n/2) 取模。

## GAS 要点

- 快速幂用 64 位乘法后取模，指数按位右移。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
