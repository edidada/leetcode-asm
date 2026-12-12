# 848. Shifting Letters（GAS 版）

[LeetCode](https://leetcode.com/problems/shifting-letters/)

## 思路

从后往前的位移可以前缀累加：先求总位移，再顺序维护前缀和，则第 i 位的位移是 `总位移 - 前缀`。取模 26 后对字符循环移位。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
