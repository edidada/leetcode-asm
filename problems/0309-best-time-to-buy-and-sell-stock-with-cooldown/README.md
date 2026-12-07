# 309. Best Time to Buy and Sell Stock with Cooldown

[LeetCode](https://leetcode.com/problems/best-time-to-buy-and-sell-stock-with-cooldown/)

## 思路

三状态 DP：`hold` 表示持股时的最大收益，`sold` 表示刚卖出，`rest` 表示冷却且空仓。每步 `hold=max(hold,rest-p)`、`sold=hold+p`（用旧 hold）、`rest=max(rest,sold)`（用旧 sold），答案取 `max(sold,rest)`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
