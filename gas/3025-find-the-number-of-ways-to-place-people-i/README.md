# 3025. Find the Number of Ways to Place People I（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-number-of-ways-to-place-people-i/)

## 思路

枚举 Alice 和 Bob 两个点，要求 Alice 在左上、Bob 在右下，即 `xi <= xj` 且 `yi >= yj`。然后枚举所有其他点，只要有一个点落在两人形成的闭矩形内，这个点对就不合法。三重循环，复杂度 O(n^3)。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^3)
- 空间：O(1)

