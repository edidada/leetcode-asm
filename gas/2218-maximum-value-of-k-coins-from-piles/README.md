# 2218. Maximum Value of K Coins From Piles（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-value-of-k-coins-from-piles/)

## 思路

分组背包。`dp[j]` 表示用 `j` 枚硬币能取得的最大价值，逐堆更新：对当前堆求前缀和 `pre[t]`，枚举从这堆取 `t` 枚，转移到 `dp[j-t] + pre[t]`。

每堆只能从顶部取，所以前缀和天然表达了「取 t 枚」的取值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(Σlen·k)
- 空间：O(k)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
