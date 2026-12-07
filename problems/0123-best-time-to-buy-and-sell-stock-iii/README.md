# 123. Best Time to Buy and Sell Stock III

[LeetCode](https://leetcode.com/problems/best-time-to-buy-and-sell-stock-iii/)

## 思路

四个状态滚动更新：首次买入、首次卖出、二次买入、二次卖出。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
