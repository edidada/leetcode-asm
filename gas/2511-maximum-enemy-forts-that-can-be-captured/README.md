# 2511. Maximum Enemy Forts That Can Be Captured（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-enemy-forts-that-can-be-captured/)

## 思路

一次遍历，记录上一个非零堡垒的值和下标。只有当相邻两个非零堡垒一个为 `1`、另一个为 `-1`（方向相反）时，它们之间连续的空堡垒 `0` 才能被捕获。捕获数量为下标差减 1，取最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

