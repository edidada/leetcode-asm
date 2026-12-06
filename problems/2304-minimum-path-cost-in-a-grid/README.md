# 2304. Minimum Path Cost in a Grid

[LeetCode](https://leetcode.com/problems/minimum-path-cost-in-a-grid/)

## 思路

逐行动态规划。`dp[j]` 表示从第一行走到当前行第 `j` 列的最小代价。

从上一行第 `k` 列移动到当前行第 `j` 列时，代价为：

```text
dp[k] + moveCost[grid[prevRow][k]][j]
```

对每个 `j` 枚举所有 `k` 取最小值，再加上当前格子的值，得到新的 `dp[j]`。最后取最后一行的最小值。

## 复杂度

- 时间：O(m · n²)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
