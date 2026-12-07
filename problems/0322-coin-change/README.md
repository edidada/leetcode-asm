# 322. Coin Change

[LeetCode](https://leetcode.com/problems/coin-change/)

## 思路

完全背包一维 DP：dp[0]=0，其余先置无穷，再按每种硬币松弛。

## 复杂度

- 时间：O(n*amount)
- 空间：O(amount)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
