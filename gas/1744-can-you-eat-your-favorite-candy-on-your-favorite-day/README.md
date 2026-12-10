# 1744. Can You Eat Your Favorite Candy on Your Favorite Day（GAS 版）

[LeetCode](https://leetcode.com/problems/can-you-eat-your-favorite-candy-on-your-favorite-day/)

## 思路

前缀和加区间判断：第 day 天结束时最多吃 (day+1)*cap 颗，开始时至少已吃 day 颗。

## GAS 要点

- 条件为 prefix[favoriteType] 小于上限且 prefix[favoriteType+1] 不小于下限；全程 64 位。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + q)
- 空间：O(n)
