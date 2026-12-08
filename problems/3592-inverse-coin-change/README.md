# 3592. Inverse Coin Change

[LeetCode](https://leetcode.com/problems/inverse-coin-change/)

## 思路

按金额从小到大推导面额。用已经确定的面额做完全背包得到 `dp[i]`：

- `dp[i] == numWays[i]`：`i` 不是新面额；
- `dp[i] < numWays[i]`：`i` 必须是一个新面额，加入后继续更新 `dp`；
- `dp[i] > numWays[i]`：无解，返回空数组。

为避免无解输入时数值爆炸，`dp` 使用 64 位并做上限截断。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
