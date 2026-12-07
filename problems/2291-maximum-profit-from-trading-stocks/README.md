# 2291. Maximum Profit From Trading Stocks

[LeetCode](https://leetcode.com/problems/maximum-profit-from-trading-stocks/)

## 思路

把每只股票看作一件物品：成本为 `present[i]`，利润为 `future[i] - present[i]`。
利润不为正的股票直接跳过。用 0/1 背包 DP，`dp[b]` 表示预算为 `b` 时能获得的
最大利润。为避免重复选择同一只股票，预算维度从大到小更新。

## 复杂度

- 时间：O(n * budget)
- 空间：O(budget)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
