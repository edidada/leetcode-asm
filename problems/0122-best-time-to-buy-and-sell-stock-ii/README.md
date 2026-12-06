# 122. Best Time to Buy and Sell Stock II

[LeetCode](https://leetcode.com/problems/best-time-to-buy-and-sell-stock-ii/)

## 思路

贪心累加所有相邻上涨的差值，等价于每天都做一次买卖。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
