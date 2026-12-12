# 3200. Maximum Height of a Triangle（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-height-of-a-triangle/)

## 思路

分别模拟第一行使用红色和第一行使用蓝色两种情况。第 `h` 行需要 `h` 个对应颜色的球，颜色逐行交替；某一行球不够时停止，两种方案中的较大高度即为答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(sqrt(red + blue))
- 空间：O(1)

