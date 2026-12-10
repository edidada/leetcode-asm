# 1759. Count Number of Homogenous Substrings（GAS 版）

[LeetCode](https://leetcode.com/problems/count-number-of-homogenous-substrings/)

## 思路

每段连续相同字符长度 L 贡献 L*(L+1)/2 个同质子串，累加后对 1e9+7 取模。

## GAS 要点

- 每段结束立即取模，避免 64 位累加溢出；乘法用 64 位。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
