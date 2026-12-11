# 2291. Maximum Profit From Trading Stocks（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-profit-from-trading-stocks/)

## 思路

把每只股票看作一件物品：成本为 `present[i]`，利润为 `future[i] - present[i]`。
利润不为正的股票直接跳过。用 0/1 背包 DP，`dp[b]` 表示预算为 `b` 时能获得的
最大利润。为避免重复选择同一只股票，预算维度从大到小更新。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * budget)
- 空间：O(budget)

