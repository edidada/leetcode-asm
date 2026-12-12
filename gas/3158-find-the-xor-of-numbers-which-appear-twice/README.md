# 3158. Find the XOR of Numbers Which Appear Twice（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-xor-of-numbers-which-appear-twice/)

## 思路

用一个计数数组统计每个值出现的次数，然后扫描所有可能的值，把出现次数恰好为 2 的值异或起来。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 值域)
- 空间：O(值域)

