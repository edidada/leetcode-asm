# 1837. Sum of Digits in Base K（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-digits-in-base-k/)

## 思路

不断除以 k，把每次余数累加，直到商为 0。

## GAS 要点

- divl 前清零 edx；商留在 eax 继续下一轮。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log_k n)
- 空间：O(1)
