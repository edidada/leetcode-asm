# 1039. Minimum Score Triangulation of Polygon（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-score-triangulation-of-polygon/)

## 思路

经典区间 DP。`dp[i][j]` 表示把顶点 `i..j` 这段多边形剖分成三角形的最小得分，枚举三角形 `(i, k, j)` 的分割点：

`dp[i][j] = min{ dp[i][k] + dp[k][j] + v[i]·v[k]·v[j] }`，`k` 取 `i+1 .. j-1`。

按区间长度从 2 递增填表，最后答案是 `dp[0][n-1]`。表用 `51 × 51` 静态数组，每次调用先清零。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n³)
- 空间：O(n²)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。