# 1696. Jump Game VI（GAS 版）

[LeetCode](https://leetcode.com/problems/jump-game-vi/)

## 思路

`dp[i]` 表示跳到 `i` 时的最大得分：`dp[i] = nums[i] + max(dp[i-k..i-1])`，`dp[0] = nums[0]`。这里用最朴素的窗口扫描（O(n·k)），逻辑与单调队列版本一致，只是常数更大。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n·k)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
