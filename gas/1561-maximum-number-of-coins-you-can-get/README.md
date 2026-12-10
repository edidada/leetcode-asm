# 1561. Maximum Number of Coins You Can Get（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-coins-you-can-get/)

## 思路

排序后最小的 n/3 堆给 Bob，剩下从 n/3 开始隔一个取一个就是每组三元组的第二大值。

## GAS 要点

- 值域 1..10000 用计数排序；用全局位置判断是否落在可取区间与奇偶位置。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)
