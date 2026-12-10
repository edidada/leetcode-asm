# 1822. Sign of the Product of an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/sign-of-the-product-of-an-array/)

## 思路

乘积符号由负数个数的奇偶决定，遇到 0 直接返回 0。

## GAS 要点

- 用异或翻转奇偶标志，不用真的累乘。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
