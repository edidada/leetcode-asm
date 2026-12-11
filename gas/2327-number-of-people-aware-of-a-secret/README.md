# 2327. Number of People Aware of a Secret（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-people-aware-of-a-secret/)

## 思路

设 `dp[d]` 为第 `d` 天第一次知道秘密的人数。第 `i` 天新增的人数等于所有仍处在
分享期内的人：某人在第 `j` 天知道秘密，则从第 `j+delay` 天到第 `j+forget-1`
天可以分享。因此

`dp[i] = sum(dp[j])`，其中 `max(0, i-forget+1) <= j <= i-delay`。

最后统计第 `n` 天仍然记得秘密的人，即学习日在 `max(0, n-forget) .. n-1` 的
人数之和。所有计算对 `1e9+7` 取模。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

