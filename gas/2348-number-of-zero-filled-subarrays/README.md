# 2348. Number of Zero-Filled Subarrays（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-zero-filled-subarrays/)

## 思路

所有元素都为零的子数组必然落在一段连续的零里。长度为 `L` 的零段可以产生 `L * (L + 1) / 2` 个零填充子数组。

从左到右扫描，维护当前零段长度 `run`。每遇到一个零，以它为结尾的新增子数组恰好有 `run` 个，因此把 `run` 累加进答案即可。答案可能超过 32 位，使用 64 位累加。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

