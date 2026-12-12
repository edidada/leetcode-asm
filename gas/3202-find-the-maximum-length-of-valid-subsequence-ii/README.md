# 3202. Find the Maximum Length of Valid Subsequence II（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-maximum-length-of-valid-subsequence-ii/)

## 思路

设合法子序列所有相邻元素之和模 k 都等于 `target`。定义 `dp[target][r]` 为以余数 r 结尾的最长长度。处理新元素 `x`（余数 `rx`）时，枚举 `target`，前一个余数必须是 `(target - rx + k) % k`，更新后取所有状态的最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(nk + k²)
- 空间：O(k²)

