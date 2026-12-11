# 2304. Minimum Path Cost in a Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-path-cost-in-a-grid/)

## 思路

逐行动态规划。`dp[j]` 表示从第一行走到当前行第 `j` 列的最小代价。

从上一行第 `k` 列移动到当前行第 `j` 列时，代价为：

```text
dp[k] + moveCost[grid[prevRow][k]][j]
```

对每个 `j` 枚举所有 `k` 取最小值，再加上当前格子的值，得到新的 `dp[j]`。最后取最后一行的最小值。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m · n²)
- 空间：O(n)

