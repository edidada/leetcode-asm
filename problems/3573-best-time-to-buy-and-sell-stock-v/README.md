# 3573. Best Time to Buy and Sell Stock V

[LeetCode](https://leetcode.com/problems/best-time-to-buy-and-sell-stock-v/)

## 思路

动态规划三种状态：`dp0[j]` 不持仓、`dp1[j]` 持有多头、`dp2[j]` 持有空头，`j` 为最多交易次数。每天从 `j = k` 向 `1` 倒序更新，这样 `dp0[j-1]` 仍是前一天的值。最后答案为 `dp0[k]`。

## 复杂度

- 时间：O(n·k)
- 空间：O(k)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
