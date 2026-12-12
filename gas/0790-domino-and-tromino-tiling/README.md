# 790. Domino and Tromino Tiling（GAS 版）

[LeetCode](https://leetcode.com/problems/domino-and-tromino-tiling/)

## 思路

经典递推：`dp[0]=1, dp[1]=1, dp[2]=2`，之后 `dp[i] = 2*dp[i-1] + dp[i-3]`，每一步对 `1e9+7` 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

