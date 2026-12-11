# 3021. Alice and Bob Playing Flower Game（GAS 版）

[LeetCode](https://leetcode.com/problems/alice-and-bob-playing-flower-game/)

## 思路

Alice 获胜当且仅当 `x + y` 为奇数，也就是 `x`、`y` 一奇一偶。答案为 `n` 中奇数个数乘 `m` 中偶数个数，加上 `n` 中偶数个数乘 `m` 中奇数个数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

