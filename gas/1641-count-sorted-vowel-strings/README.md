# 1641. Count Sorted Vowel Strings（GAS 版）

[LeetCode](https://leetcode.com/problems/count-sorted-vowel-strings/)

## 思路

长度为 n 的非递减元音串数量等于 C(n+4,4)，直接计算连乘后除以 24。

## GAS 要点

- 四个因子逐次乘入，最后用 divl 求精确商。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
