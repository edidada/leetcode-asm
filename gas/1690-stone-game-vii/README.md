# 1690. Stone Game VII（GAS 版）

[LeetCode](https://leetcode.com/problems/stone-game-vii/)

## 思路

区间 DP。设 `pre` 为前缀和，`dp[i][j]` 表示区间 `[i, j]` 上"当前玩家"能比对手多拿的分数：

`dp[i][j] = max(pre[j+1]-pre[i+1] - dp[i+1][j], pre[j]-pre[i] - dp[i][j-1])`

即拿掉左端或右端后，剩余和归自己，再减去对手在同一子区间上的最优收益。按区间长度递增计算，答案取 `dp[0][n-1]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n²)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
