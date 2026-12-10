# 221. Maximal Square（GAS 版）

[LeetCode](https://leetcode.com/problems/maximal-square/)

## 思路

二维 DP：dp[i][j] = 1 + min(左上, 上, 左)，返回最大边长的平方。

## GAS 要点

- 行跨度固定 128 个 int，用 shll \ 换算行偏移。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(m*n)
