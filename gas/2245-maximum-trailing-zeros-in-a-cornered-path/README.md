# 2245. Maximum Trailing Zeros in a Cornered Path（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-trailing-zeros-in-a-cornered-path/)

## 思路

路径上的尾零数只取决于 2 与 5 的因子个数：`min(Σv2, Σv5)`。

对每个格子拆出 `v2`、`v5`，做行前缀 `R2/R5` 与列前缀 `C2/C5`。然后以每个格子为拐角枚举四种「一段竖 + 一段横」的组合，竖段包含本格、横段不含本格，避免重复计数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·n)
- 空间：O(m·n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
