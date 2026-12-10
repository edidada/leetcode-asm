# 2086. Minimum Number of Food Buckets to Feed the Hamsters（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-food-buckets-to-feed-the-hamsters/)

## 思路

贪心：未被喂食的仓鼠优先在其右侧放桶（可同时喂到两只），否则尝试左侧；都不行则无解。

## GAS 要点

- 左侧已有桶时直接跳过；末尾仓鼠只能靠左侧桶。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
