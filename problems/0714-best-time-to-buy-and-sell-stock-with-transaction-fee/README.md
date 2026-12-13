# 714. Best Time to Buy and Sell Stock with Transaction Fee

[LeetCode](https://leetcode.com/problems/best-time-to-buy-and-sell-stock-with-transaction-fee/)

## 思路

维护两个状态：`hold`（持有股票的最大收益）与 `cash`（空仓的最大收益）。每天先用 `hold + price - fee` 更新 `cash`，再用 `cash - price` 更新 `hold`，两者都只增不减。

## 复杂度

- 时间 O(n)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
