# 2706. Buy Two Chocolates（GAS 版）

[LeetCode](https://leetcode.com/problems/buy-two-chocolates/)

## 思路

遍历价格数组，维护最小的两个价格。若二者之和不超过 `money`，返回 `money - sum`；否则一分钱都不花，返回 `money`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

