# 822. Card Flipping Game（GAS 版）

[LeetCode](https://leetcode.com/problems/card-flipping-game/)

## 思路

如果一张牌正反面数字相同，这个数字无论怎么翻都会出现，因此永远不能成为答案（标记为坏）。其余数字中取最小值即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)

