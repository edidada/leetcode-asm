# 2209. Minimum White Tiles After Covering With Carpets（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-white-tiles-after-covering-with-carpets/)

## 思路

`dp[i][j]` 表示前 `i` 块砖用 `j` 张地毯后仍露出的白砖数：

- 第 `i` 块不铺：`dp[i-1][j] + (floor[i-1]=='1')`
- 第 `i` 块铺（地毯右端对齐 `i`）：`dp[max(0, i-L)][j-1]`

取两者较小值，答案为 `dp[n][numCarpets]`。二维表按行优先展平在静态区。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n·C)
- 空间：O(n·C)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
