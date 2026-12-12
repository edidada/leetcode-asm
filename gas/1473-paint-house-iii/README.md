# 1473. Paint House III（GAS 版）

[LeetCode](https://leetcode.com/problems/paint-house-iii/)

## 思路

`dp[color][groups]` 表示处理到当前房子、当前房子颜色为 `color`、已经形成 `groups` 个连续颜色块时的最小花费，逐行滚动。

转移时：

- 沿用同色：`dp[c][g]`；
- 换色：`min(dp[c'][g-1])`，`c' != c`。

若房子已上色（`houses[i] != 0`）则只允许该颜色且不增加花费，否则加上 `cost[i][c-1]`。无解状态用 `1e9` 表示。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m × n² × target)
- 空间：O(n × target)

参数说明：`m` 在 `r9d`，`n` 在 `[rbp+16]`，`target` 在 `[rbp+24]`。

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
